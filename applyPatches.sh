#!/usr/bin/env bash

# Apply the patches in this directory to a LineageOS 17.1 or RR-Q (Android 10) source tree.
# Based on Flamefire's applyPatches.sh: https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches
# Patches are sorted by what they are for: fixes/ security/ features/ look/ sony/ build/
# Each of those has a folder per ROM:
#   base/       every Android 10 tree
#   lineage/    LineageOS 17.1 only (used when the tree has vendor/lineage)
#   rr/         RR-Q only (used when the tree has vendor/rr)
#   rr-asb/     (in security/) RR-Q only: Android security bulletin fixes RR-Q is missing
#               (LineageOS 17.1 already has them)
#
# The order is base, then lineage or rr, then rr-asb. Within each of these the patches of all
# categories go together by file name, so the category never changes the order: some patches
# need another one first, and can be moved to a different category without breaking that.
#
# Each patch must start with `# PWD: <rel path>`
# where `<rel path>` is the relative path from the android root dir,
# i.e. what would be `$ANDROID_BUILD_TOP`, to the path where the patch should be applied.
#
# The source tree is the directory above this one (<tree>/build-lineage/applyPatches.sh),
# else two levels up, else $ANDROID_BUILD_TOP, else the current directory.

set -euo pipefail

GREEN='\033[0;32m'
LGREEN='\033[1;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
NC='\033[0m'
PATCH_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

function showError {
    echo -e "${RED}ERROR: $@${NC}" && false
}

script_name=$(basename "$0")
for arg in "$@"; do
    case "$arg" in
        '--help'|'-h')
            echo "Usage: $script_name [--clean | --dry-run]"
            echo
            echo "Applies every category's base/ patches, then lineage/ or rr/ (picked from the tree)."
            echo
            echo "Options:"
            echo "  --clean     Revert the patched repos instead of patching (git reset --hard + clean)"
            echo "  --dry-run   Only check that everything applies; the tree is not changed"
            exit 0
            ;;
        '--clean')      clean_patch_dirs=1;;
        '--dry-run')    dry_run=1;;
        *)              showError "unknown option: $arg"
    esac
done

# Prefer the tree this script lives in, so a shell set up for another tree can't redirect it.
if [ -f "$PATCH_ROOT/../build/envsetup.sh" ]; then
    repo_root=$(readlink -f "$PATCH_ROOT/..")
elif [ -f "$PATCH_ROOT/../../build/envsetup.sh" ]; then
    repo_root=$(readlink -f "$PATCH_ROOT/../..")
else
    repo_root=$(readlink -f "${ANDROID_BUILD_TOP:-$PWD}")
fi
if [ ! -f "$repo_root/build/envsetup.sh" ]; then
    showError "Failed to find the source tree root (tried $repo_root). Run this from the top of the tree."
fi
if [ -d "$repo_root/vendor/rr" ]; then
    rom_dir=rr
elif [ -d "$repo_root/vendor/lineage" ]; then
    rom_dir=lineage
else
    showError "Neither vendor/rr nor vendor/lineage found in $repo_root"
fi
echo "Tree: $repo_root  (ROM patches: $rom_dir/)"

numApplied=0
numSkipped=0
numWarned=0

# --dry-run: apply to a throwaway index per repo, so later patches stack on earlier ones
# without touching any files.
dry_tmp=""
declare -A dry_index=()
if [ "${dry_run:-}" ]; then
    dry_tmp=$(mktemp -d)
    trap 'rm -rf "$dry_tmp"' EXIT
fi

function gitApply {
    # gitApply <repo dir> <git apply args...>
    local dir=$1; shift
    if [ "${dry_run:-}" ]; then
        local key=${dir//\//_}
        if [ -z "${dry_index[$key]:-}" ]; then
            dry_index[$key]="$dry_tmp/$key.idx"
            GIT_INDEX_FILE="${dry_index[$key]}" git -C "$dir" read-tree HEAD
        fi
        GIT_INDEX_FILE="${dry_index[$key]}" git -C "$dir" apply --cached "$@"
    else
        git -C "$dir" apply "$@"
    fi
}

function applyPatch {
    patch=${1:?"No patch specified"}

    if ! patch_dir=$(head -n1 "$patch" | grep "# PWD: " | awk '{print $NF}') || [[ "$patch_dir" == "" ]]; then
        showError "Faulty patch: $patch"
    fi
    dir="$repo_root/$patch_dir"
    if [ ! -d "$dir" ]; then
        showError "$patch_dir (from ${patch#$PATCH_ROOT/}) does not exist in this tree"
    fi

    if [ "${clean_patch_dirs:-}" ]; then
        if ! git -C "$dir" diff --quiet || [ -n "$(git -C "$dir" status --porcelain)" ]; then
            echo -n "Cleaning ${patch_dir}: "
            git -C "$dir" reset --hard --quiet
            git -C "$dir" clean -d --force --quiet
            echo -e "${LGREEN}Done.${NC}"
        else
            echo "Ignoring ${patch_dir}  (no changes detected)"
        fi
        return
    fi

    msg="${patch#$PATCH_ROOT/}"
    echo -en "Applying $msg in ${patch_dir}: "
    if ! grep -qE '^(diff --git |\+\+\+ )' "$patch"; then
        echo -e "${LGREEN}Skipped (empty).${NC}"
        ((++numSkipped))
        return
    fi
    # If the reverse patch could be applied, then the patch was likely already applied
    gitApply "$dir" --check --reverse -p1 --whitespace=nowarn "$patch" &> /dev/null && applied=1 || applied=0
    if out=$(gitApply "$dir" -p1 --whitespace=nowarn "$patch" 2>&1); then
        echo -e "${LGREEN}Done.${NC}"
        ((++numApplied))
        # We applied the patch but could apply the reverse before, i.e. would detect it as already applied.
        # This may happen for patches only deleting stuff where the reverse (adding it) may succeed via fuzzy match
        if [[ $applied == 1 ]]; then
            echo -e "${YELLOW}WARNING${NC}: Skip detection will not work correctly for this patch!"
            ((++numWarned))
        fi
    elif [[ $applied == 1 ]]; then
        echo -e "${GREEN}Skipped (already applied).${NC}"
        ((++numSkipped))
    else
        echo -e "${RED}Failed!${NC}"
        echo "$out"
        exit 1
    fi
}

all_patches=()
for folder in base "$rom_dir" "$rom_dir-asb"; do
    while IFS=$'\t' read -r _ p; do
        all_patches+=("$p")
    done < <(for p in "$PATCH_ROOT"/{fixes,security,features,look,sony,build}/"$folder"/*.patch; do
        [ -e "$p" ] && printf '%s\t%s\n' "$(basename "$p")" "$p"
    done | LC_ALL=C sort)
done
if [ ${#all_patches[@]} -eq 0 ]; then
    showError "No patches found in $PATCH_ROOT"
fi

# Patches for the same repo stack on each other, so an early one may no longer reverse-apply once a
# later one is applied on top. For each repo, find the newest patch that is already applied and
# treat it and every earlier patch for that repo as applied.
declare -A already_applied=()
if [ -z "${clean_patch_dirs:-}" ]; then
    declare -A repo_patches=()
    repo_order=()
    for p in "${all_patches[@]}"; do
        d=$(head -n1 "$p" | grep "# PWD: " | awk '{print $NF}') || continue
        [ -z "${repo_patches[$d]+x}" ] && repo_order+=("$d")
        repo_patches[$d]+="$p"$'\n'
    done
    for d in "${repo_order[@]}"; do
        [ -d "$repo_root/$d" ] || continue
        mapfile -t mine < <(printf '%s' "${repo_patches[$d]}")
        for ((i=${#mine[@]}-1; i>=0; i--)); do
            if git -C "$repo_root/$d" apply --check --reverse -p1 --whitespace=nowarn "${mine[$i]}" &> /dev/null; then
                for ((j=0; j<=i; j++)); do already_applied["${mine[$j]}"]=1; done
                break
            fi
        done
    done
fi

for p in "${all_patches[@]}"; do
    if [ -n "${already_applied[$p]:-}" ]; then
        echo -e "Applying ${p#$PATCH_ROOT/}: ${GREEN}Skipped (already applied).${NC}"
        ((++numSkipped))
        continue
    fi
    applyPatch "$p"
done

if [ "${clean_patch_dirs:-}" ]; then
    echo -e "${LGREEN}Cleaning done.${NC}"
else
    [ "${dry_run:-}" ] && echo -e "${YELLOW}Dry run: nothing was changed.${NC}"
    echo -e "Patching done! ${LGREEN}Applied: ${numApplied}${NC}, ${GREEN}skipped: ${numSkipped}${NC}, ${YELLOW}warnings: ${numWarned}${NC}"
fi
