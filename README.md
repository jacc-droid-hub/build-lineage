# fun-guy-patches

Source patches for LineageOS 17.1 and RR-Q (Android 10) builds of the Sony devices in
jacc-droid-hub (pdx206, lilac, pioneer, xz2c, ...). One branch serves both ROMs.

Sync it to `fun-guy-patches/` in the root of the tree with the same `roomservice.xml` line
on both LineageOS 17.1 and RR-Q:

```xml
<project name="jacc-droid-hub/fun-guy-patches" path="fun-guy-patches" remote="github" revision="lineage-17.1" />
```

Apply after `repo sync`:

```bash
bash fun-guy-patches/applyPatches.sh --dry-run   # check only, changes nothing
bash fun-guy-patches/applyPatches.sh             # apply
bash fun-guy-patches/applyPatches.sh --clean     # git reset --hard + clean every repo a patch touches
```

The script applies these folders in order, each in alphabetical order. Patches that are
already applied are skipped, so it's safe to run again.

| Folder | Applied to |
|---|---|
| `base/` | every Android 10 tree |
| `lineage/` | LineageOS 17.1 only (tree has `vendor/lineage`) |
| `rr/` | RR-Q only (tree has `vendor/rr`) |
| `hardware/` | every build: each patch only touches its own platform's code (sm8250, sdm845) or does nothing elsewhere |

Every patch starts with `# PWD: <repo>` and a short description of what it fixes.

## `base/`

| Patch | Repo |
|---|---|
| `add-missing-nothrow` | `bionic` |
| `add-network-stack-permission` | `packages/modules/NetworkStack` |
| `allow-fsck-exfat-read-only-check` | `system/sepolicy` |
| `allow-whitelisting-of-default-apps` | `packages/apps/Settings` |
| `classic-power-menu-framework` | `frameworks/base` |
| `classic-power-menu-lineage-sdk` | `lineage-sdk` |
| `classic-power-menu-lineageparts` | `packages/apps/LineageParts` |
| `disable-provision-toggles` | `packages/apps/Settings` |
| `dont-assume-default-apps-are-whitelisted` | `frameworks/base` |
| `dont-export-libm-libc-symbols` | `bionic` |
| `fix_audit2allow` | `external/selinux` |
| `fix-class-templates` | `libnativehelper` |
| `fix-fallthrough-in-keymaster` | `system/keymaster` |
| `fix-llvm-unwind-warning-and-findUnwindSections` | `external/libunwind_llvm` |
| `fix-messaging-doze` | `packages/apps/Messaging` |
| `fix-native-vulkan` | `frameworks/native` |
| `fix-netd-bpf-tcp-flag-size` | `system/netd` |
| `fix-RVO-in-bandwidthcontroller` | `system/netd` |
| `fix-self-assign-in-libnetdbpf` | `system/netd` |
| `fix-setLocked-signature` | `system/libhidl` |
| `fix-veritykeyid-with-openssl3` | `build/make` |
| `full-username-in-build-number` | `build/make` |
| `iptables-wait-for-xtables-lock-by-default` | `external/iptables` |
| `lineageparts-seekbar-step-buttons` | `packages/apps/LineageParts` |
| `livedisplay-sdm-saturation-threshold` | `hardware/lineage/livedisplay` |
| `make-hidl_enum_values-inline` | `system/tools/hidl` |
| `make-stub-symbols-visible` | `build/soong` |
| `netd-fall-back-to-iptables-without-bpf` | `system/netd` |
| `networkstack-non-google-connectivity-check` | `packages/modules/NetworkStack` |
| `ntp-ask-router-first-then-pool` | `frameworks/base` |
| `provision-carriers` | `frameworks/opt/telephony` |
| `remove-fallthrough-warning` | `bionic` |
| `recovery-always-adb-and-ask` | `bootable/recovery` |
| `recovery-device-usb-ids` | `bootable/recovery` |
| `recovery-lineage16-style-menus` | `bootable/recovery` |
| `recovery-touch-protocol-a-lift` | `bootable/recovery` |
| `remove_log_check` | `system/core` |
| `services-drop-provider-only-services` | `frameworks/base` |
| `settings-show-imei-without-meid` | `packages/apps/Settings` |
| `settings-show-injected-tiles-after-setup` | `packages/apps/Settings` |
| `settings-connectivity-check-switch` | `packages/apps/Settings` |
| `settings-stock-size-unlock-pattern` | `packages/apps/Settings` |
| `settings-usb-mass-storage-option` | `packages/apps/Settings` |
| `setupwizard-enable-wifi-only-once` | `packages/apps/SetupWizard` |
| `setupdesign-fillcontentlayout-max-size-setter` | `external/setupdesign` |
| `show-adb-root-option` | `packages/apps/Settings` |
| `suppress-bool-operation-warning` | `system/tools/hidl` |
| `systemui-skip-wallpaper-reveal-unless-display-sized` | `frameworks/base` |
| `systemui-stock-size-unlock-pattern` | `frameworks/base` |
| `update-abi-dumps` | `prebuilts/abi-dumps/vndk` |
| `update-clang` | `build/soong` |
| `update-cpp-define-generator` | `art` |
| `use-uxtw-instead-of-lsl-for-asm` | `art` |
| `vold-skip-exfat-fsck-when-clean` | `system/vold` |
| `vpn-allow-local-network-access-netd` | `system/netd` |
| `vpn-allow-local-network-access-settings` | `packages/apps/Settings` |
| `workaround_egl_lib_symbols` | `frameworks/native` |

## `lineage/`

| Patch | Repo |
|---|---|
| `advanced-restart-on-lockscreen-lineage-sdk` | `lineage-sdk` |
| `advanced-restart-on-lockscreen-Settings` | `packages/apps/Settings` |
| `allow-newer-kernel-clang` | `vendor/lineage` |
| `assist-key-double-tap-framework` | `frameworks/base` |
| `assist-key-double-tap-lineage-sdk` | `lineage-sdk` |
| `assist-key-double-tap-lineageparts` | `packages/apps/LineageParts` |
| `configurable_fp_base` | `frameworks/base` |
| `configurable_fp_lineage-sdk` | `lineage-sdk` |
| `configurable_fp_Settings` | `packages/apps/Settings` |
| `fix_charge_sound_uri` | `frameworks/base` |
| `fix-custom-apn-script` | `vendor/lineage` |
| `microg-classic-signature-spoofing` | `frameworks/base` |
| `power-menu-emergency-and-lockdown-lineageparts` | `packages/apps/LineageParts` |
| `remove-updater` | `vendor/lineage` |
| `settings-refresh-rate-ui-1-port-from-18.1` | `packages/apps/Settings` |
| `settings-refresh-rate-ui-2-fixes` | `packages/apps/Settings` |
| `settings-slider-for-animation-scales` | `packages/apps/Settings` |
| `surfaceflinger-show-refresh-rate-query` | `frameworks/native` |
| `update-kernel-clang-for-host-cc` | `vendor/lineage` |

## `rr/`

| Patch | Repo |
|---|---|
| `allow-newer-kernel-clang` | `vendor/rr` |
| `configurable_fp_base` | `frameworks/base` |
| `configurable_fp_lineage-sdk` | `lineage-sdk` |
| `configurable_fp_Settings` | `packages/apps/Settings` |
| `firewall-lan-base` | `frameworks/base` |
| `firewall-lan-LineageParts` | `packages/apps/LineageParts` |
| `firewall-lan-netd` | `system/netd` |
| `firewall-lan-Settings` | `packages/apps/Settings` |
| `fix-custom-apn-script` | `vendor/rr` |
| `fix-qstilehost-isstock-npe` | `frameworks/base` |
| `fix-customtile-npe` | `frameworks/base` |
| `microg-fake-signinginfo` | `frameworks/base` |
| `remove-updater` | `vendor/rr` |
| `systemui-wallpaper-reveal-use-stop-duration` | `frameworks/base` |
| `update-kernel-clang-for-host-cc` | `vendor/rr` |

## `hardware/`

| Patch | Repo |
|---|---|
| `edo-resend-screen-brightness-at-boot` | `frameworks/base` |
| `sdm845-display-fix-newer-clang-compile-error` | `hardware/qcom-caf/sdm845/display` |
| `sm8250-display-colormetadata-size-for-sony-blobs` | `hardware/qcom-caf/sm8250/display` |
| `sm8250-display-fix-newer-clang-compile-error` | `hardware/qcom-caf/sm8250/display` |

## `manifests/`

Local manifests to copy into `.repo/local_manifests/` (not applied by `applyPatches.sh`):

| File | Tree | What |
|---|---|---|
| `lineage-microg.xml` | LineageOS 17.1 | microG `vendor/partner_gms`, pinned to `0594cee` (newer upstream doesn't boot on Q) |
| `rr-microg-pin.xml` | RR-Q | replaces RR's `snippets/revived.xml` microG entry with the same pin |

After switching an existing checkout to the pin, move away the untracked APKs the newer
revision downloaded (the pinned commit has them in git), then `repo sync vendor/partner_gms`.
