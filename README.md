# build-lineage

Local manifests, source patches and build steps for LineageOS 17.1 and ResurrectionRemix
Revived (RR-Q), both Android 10, on Sony Xperia phones.

## Devices

| Codename | Phone | Platform | Status |
|---|---|---|---|
| lilac | Xperia XZ1 Compact | yoshino (msm8998) | tested |
| poplar | Xperia XZ1 | yoshino (msm8998) | untested |
| maple | Xperia XZ Premium | yoshino (msm8998) | untested |
| pioneer | Xperia XA2 | nile (sdm630) | tested |
| discovery | Xperia XA2 Ultra | nile (sdm630) | untested |
| voyager | Xperia XA2 Plus | nile (sdm630) | untested |
| kirin | Xperia 10 | nile (sdm630) | untested |
| mermaid | Xperia 10 Plus | nile (sdm636) | untested |
| apollo | Xperia XZ2 Compact | tama (sdm845) | tested |
| akari | Xperia XZ2 | tama (sdm845) | untested |
| akatsuki | Xperia XZ3 | tama (sdm845) | untested |
| aurora | Xperia XZ2 Premium | tama (sdm845) | untested |
| pdx206 | Xperia 5 II | edo (sm8250) | tested |
| pdx203 | Xperia 1 II | edo (sm8250) | untested |
| pdx204 | Xperia PRO | edo (sm8250) | untested |

"Untested" means nobody has run it on the phone yet, and a complete build may not have been tried
either.

## What's in here

| Path | What |
|---|---|
| `local_manifests/lineage-17.1/` | local manifests for a LineageOS 17.1 tree |
| `local_manifests/rr-q/` | local manifests for an RR-Q tree |
| `applyPatches.sh` | applies the patches below, see [PATCHES.md](PATCHES.md) |
| `fixes/` | bug fixes |
| `security/` | security fixes, hardening and privacy |
| `features/` | new functions and options |
| `look/` | styles, icons, colours and fonts |
| `sony/` | workarounds for Sony's own hardware, files and modem setup |
| `build/` | compile fixes, and what is left out of the ROM |
| `security/rr-asb/` | security bulletin fixes (2023-12 to 2025-05) that RR-Q is missing; applied automatically on RR-Q trees, see [PATCHES.md](PATCHES.md#bulletin-fixes-for-rr-q-securityrr-asb) |

Both manifest sets hold the same files except for microG:

| File | What |
|---|---|
| `roomservice.xml` | the device, kernel and vendor repos, XperiaModules (XperiaParts and the shared Sony code), Cromite, the classic apps (`vendor/classic`), and this repo |
| `removal_manifest.xml` | drops the macOS prebuilts |
| `microg.xml` (17.1) / `microg-pin.xml` (RR-Q) | microG `vendor/partner_gms` pinned to `0594cee`; newer revisions don't boot on Android 10 |

## First-time setup

1. Set up the build machine following the LineageOS wiki, up to "Initialize the LineageOS
   source repository": https://wiki.lineageos.org/devices/pioneer/build/

2. Make a folder for the tree and initialize it. For LineageOS 17.1:

    ```bash
    mkdir -p ~/android/lineage-17 && cd ~/android/lineage-17
    ```

    ```bash
    repo init -u https://github.com/LineageOS/android.git -b lineage-17.1 --git-lfs
    ```

    For RR-Q instead:

    ```bash
    mkdir -p ~/android/rr-q && cd ~/android/rr-q
    ```

    ```bash
    repo init -u https://github.com/ResurrectionRemix-Revived/manifest.git -b Q --git-lfs
    ```

3. Copy in the local manifests for that tree. Use `lineage-17.1` or `rr-q` to match step 2:

    ```bash
    git clone -b lineage-17.1 https://github.com/jacc-droid-hub/build-lineage.git /tmp/build-lineage && mkdir -p .repo/local_manifests && cp /tmp/build-lineage/local_manifests/lineage-17.1/*.xml .repo/local_manifests/ && rm -rf /tmp/build-lineage
    ```

    To save space, you can delete the lines for phones you won't build from
    `.repo/local_manifests/roomservice.xml`. Keep the kernel and the `*-common` repos of each
    platform you do build.

4. Sync:

    ```bash
    repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune -j32
    ```

    This is much faster than a plain `repo sync`, but its 32 parallel fetches can hit GitHub's
    and Google's rate limits, so a first sync often stops with errors partway through. That's
    expected: run the same command again (a second or third pass usually finishes it; already
    fetched repos are kept). On a slow connection, drop `-j32` so repo uses its default number
    of jobs.

5. Tell git about Change-Id trailers (once per machine):

    ```bash
    git config --global --get-regexp 'trailer\.' | grep -qF 'Change-Id' || git config --global trailer.changeid.key "Change-Id"
    ```

6. Apply the patches. `--dry-run` checks them first and changes nothing:

    ```bash
    bash build-lineage/applyPatches.sh --dry-run
    ```

    ```bash
    bash build-lineage/applyPatches.sh
    ```

## Building

From the root of the tree:

```bash
source build/envsetup.sh
```

Pick the phone by codename from the table above. On LineageOS:

```bash
lunch lineage_pdx206-userdebug
```

On RR-Q:

```bash
lunch rr_pdx206-userdebug
```

For a microG build (microG apps plus the Cromite WebView), also run this before building.
On LineageOS:

```bash
export WITH_GMS=true
```

On RR-Q, use RR's own switch instead (`GAPPS=true` is for GApps, and leaving it unset makes a
vanilla build):

```bash
export GAPPS=false
```

The Cromite APK (~300 MB) is too big for git. `source build/envsetup.sh` downloads it the first
time and checks it against the pinned SHA-256, the way microG's `vendor/partner_gms` fetches its
APKs. If that download fails (no network, say), the build keeps the stock WebView; run
`vendor/cromite/update.sh` to try again.

Then build:

```bash
m bacon -j32
```

Build with `m bacon`, not individual image targets, which can run the machine out of memory.
The flashable zip ends up in `out/target/product/<codename>/`.

Each phone takes a lot of space in `out/`. If the disk is tight, build one phone at a time and
delete its `out/target/product/<codename>` folder when you're done with it.

Before you build a different phone in the same `out/`, delete the last phone's kernel headers.
Otherwise a few shared libraries can keep using them, and that crashed the sound service on an XZ2
Compact built right after a 5 II:

```bash
rm -rf out/soong/.intermediates/vendor/lineage/build/soong/generated_kernel_includes
```

## Updating

Undo the patches first, so `repo sync` can update the patched repos cleanly, then sync and
patch again:

```bash
bash build-lineage/applyPatches.sh --clean
```

```bash
repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune -j32
```

If the sync stops with errors (rate limits), run it again; see step 4 of first-time setup.

```bash
bash build-lineage/applyPatches.sh
```

`--clean` runs `git reset --hard` and `git clean` in every repo a patch touches. Commit or save
any of your own changes in those repos first.

Trees set up before the Oreo recents moved into SystemUI itself still have
`.repo/local_manifests/legacyrecents.xml` (`vendor/extra`). Delete it before syncing: SystemUI
has the Oreo recents built in now, and `vendor/extra` would swap in an older SystemUI build
with a stale permissions file.

## Credits

The patch set and `applyPatches.sh` started from Alexander Grund's (Flamefire)
[LineageOS 17.1 patches for the Xperia XZ1 Compact](https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches): many of the
build and bug fixes, the updater and APN-script patches, and the Android security bulletin
backports that `security/rr-asb/` carries over to RR-Q all come from there. [PATCHES.md](PATCHES.md#credits)
lists them. Thanks also to the LineageOS, ResurrectionRemix-Revived and microG projects.
