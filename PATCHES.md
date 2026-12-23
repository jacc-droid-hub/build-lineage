# Patches

Source patches for LineageOS 17.1 and RR-Q (Android 10). One branch serves both ROMs. See
[README.md](README.md) for the full build steps.

Apply after `repo sync`:

```bash
bash build-lineage/applyPatches.sh --dry-run   # check only, changes nothing
bash build-lineage/applyPatches.sh             # apply
bash build-lineage/applyPatches.sh --clean     # git reset --hard + clean every repo a patch touches
```

The script applies these folders in order, each in alphabetical order. Patches that are
already applied are skipped, so it's safe to run again.

| Folder | Applied to |
|---|---|
| `base/` | every Android 10 tree |
| `lineage/` | LineageOS 17.1 only (tree has `vendor/lineage`) |
| `rr/` | RR-Q only (tree has `vendor/rr`) |
| `hardware/` | every build: each patch only touches its own platform's code (sm8250, sdm845) or does nothing elsewhere |
| `rr-asb/` | RR-Q only, applied last: Android security bulletin fixes RR-Q is missing |

Every patch starts with `# PWD: <repo>` and a short description of what it fixes.

Many of these come from [Flamefire's lilac patches](https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches); see [Credits](#credits).

`vendor-apn-list` (in `lineage/` and `rr/`) is generated: it swaps the ROM's APN list for the one
newer LineageOS builds from [vendor/apn](https://github.com/LineageOS/android_vendor_apn).
Networks that list has nothing for keep the ROM's old entries, then `extra-apns.xml` (the Sony
XZ1C's old custom list, formerly yoshino-common's `CUSTOM_APNS_FILE`) fills in any network still
missing. To refresh it from a newer vendor/apn:

```bash
git clone https://github.com/LineageOS/android_vendor_apn
bash build-lineage/updateApns.sh android_vendor_apn ~/android/lineage-17 ~/android/rr-q
```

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
| `default-video-calling-off` | `frameworks/opt/net/ims` |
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
| `global-unknown-sources-framework` | `frameworks/base` |
| `global-unknown-sources-settings` | `packages/apps/Settings` |
| `iptables-wait-for-xtables-lock-by-default` | `external/iptables` |
| `lineageparts-seekbar-step-buttons` | `packages/apps/LineageParts` |
| `livedisplay-sdm-saturation-threshold` | `hardware/lineage/livedisplay` |
| `live-wallpaper-black-until-unlock` | `frameworks/base` |
| `livedisplay-sdm-factory-calibration` | `hardware/lineage/livedisplay` |
| `low-battery-shutdown-countdown` | `frameworks/base` |
| `make-hidl_enum_values-inline` | `system/tools/hidl` |
| `make-stub-symbols-visible` | `build/soong` |
| `messaging-fix-null-sim-name-crash` | `packages/apps/Messaging` |
| `netd-fall-back-to-iptables-without-bpf` | `system/netd` |
| `networkstack-non-google-connectivity-check` | `packages/modules/NetworkStack` |
| `ntp-ask-router-first-then-pool` | `frameworks/base` |
| `power-menu-emergency-and-lockdown-lineageparts` | `packages/apps/LineageParts` |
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
| `systemui-legacy-recents-builtin` | `frameworks/base` |
| `systemui-skip-wallpaper-reveal-unless-display-sized` | `frameworks/base` |
| `systemui-stock-size-unlock-pattern` | `frameworks/base` |
| `telephony-sony-somchook-apn-profile` | `frameworks/opt/telephony` |
| `telephony-uicc-recheck-card-removed-before-prompt` | `frameworks/opt/telephony` |
| `telephony-sony-sim-detect` | `frameworks/opt/telephony` |
| `telephony-single-sim-no-preferred-data-modem` | `frameworks/opt/telephony` |
| `settings-apn-radio-hitbox` | `packages/apps/Settings` |
| `telephonyprovider-reload-changed-apn-list` | `packages/providers/TelephonyProvider` |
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
| `remove-updater` | `vendor/lineage` |
| `settings-refresh-rate-ui-1-port-from-18.1` | `packages/apps/Settings` |
| `settings-refresh-rate-ui-2-fixes` | `packages/apps/Settings` |
| `settings-slider-for-animation-scales` | `packages/apps/Settings` |
| `surfaceflinger-show-refresh-rate-query` | `frameworks/native` |
| `update-kernel-clang-for-host-cc` | `vendor/lineage` |
| `vendor-apn-list` | `vendor/lineage` |

## `rr/`

| Patch | Repo |
|---|---|
| `allow-newer-kernel-clang` | `vendor/rr` |
| `bar-colors-framework` | `frameworks/base` |
| `bar-colors-settings` | `packages/apps/Settings` |
| `classic-power-menu-rr-reboot` | `frameworks/base` |
| `classic-power-menu-rr-settings` | `packages/apps/Settings` |
| `classic-power-menu-rr-switches` | `frameworks/base` |
| `configurable_fp_base` | `frameworks/base` |
| `configurable_fp_lineage-sdk` | `lineage-sdk` |
| `configurable_fp_Settings` | `packages/apps/Settings` |
| `firewall-lan-base` | `frameworks/base` |
| `firewall-lan-LineageParts` | `packages/apps/LineageParts` |
| `firewall-lan-netd` | `system/netd` |
| `firewall-lan-Settings` | `packages/apps/Settings` |
| `fix-custom-apn-script` | `vendor/rr` |
| `fix-multi-icon-pack` | `packages/overlays/Resurrection` |
| `fix-navbar-button-mode` | `frameworks/base` |
| `fix-qstilehost-isstock-npe` | `frameworks/base` |
| `fix-customtile-npe` | `frameworks/base` |
| `fix-systemui-crashes` | `frameworks/base` |
| `lock-screen-fixes-framework` | `frameworks/base` |
| `lock-screen-fixes-settings` | `packages/apps/Settings` |
| `microg-fake-signinginfo` | `frameworks/base` |
| `qs-system-info-multiple-framework` | `frameworks/base` |
| `qs-system-info-multiple-settings` | `packages/apps/Settings` |
| `qs-system-info-sepolicy-edo-common` | `device/sony/edo-common` |
| `qs-system-info-sepolicy-nile-common` | `device/sony/nile-common` |
| `qs-system-info-sepolicy-tama-common` | `device/sony/tama-common` |
| `qs-system-info-sepolicy-yoshino-common` | `device/sony/yoshino-common` |
| `recents-style-framework` | `frameworks/base` |
| `recents-style-settings` | `packages/apps/Settings` |
| `remove-updater` | `vendor/rr` |
| `settings-color-picker-lineage-presets` | `packages/apps/Settings` |
| `settings-keep-animation-scales` | `packages/apps/Settings` |
| `settings-landscape-preview` | `packages/apps/Settings` |
| `settings-lineage-search-bar` | `packages/apps/Settings` |
| `settings-lineage-search-bar-results` | `packages/apps/SettingsIntelligence` |
| `settings-seekbar-buttons` | `packages/apps/Settings` |
| `settings-volte-vowifi-icon-preview` | `packages/apps/Settings` |
| `slim-recents-split-screen` | `frameworks/opt/slimrecent` |
| `styles-android-4x-framework` | `frameworks/base` |
| `styles-android-4x-overlays` | `packages/overlays/Resurrection` |
| `styles-android-4x-settings` | `packages/apps/Settings` |
| `styles-android-4x-vendor` | `vendor/rr` |
| `statusbar-battery-charging-color-framework` | `frameworks/base` |
| `statusbar-battery-charging-color-settings` | `packages/apps/Settings` |
| `statusbar-battery-text-spacing` | `frameworks/base` |
| `statusbar-edge-padding-framework` | `frameworks/base` |
| `statusbar-scale-contents-framework` | `frameworks/base` |
| `statusbar-scale-contents-overlays` | `packages/overlays/Resurrection` |
| `statusbar-scale-contents-settings` | `packages/apps/Settings` |
| `statusbar-scale-contents-vendor` | `vendor/rr` |
| `systemui-wallpaper-reveal-use-stop-duration` | `frameworks/base` |
| `ui-radius-rectangle-overlays` | `packages/overlays/Resurrection` |
| `text-style-everywhere-framework` | `frameworks/base` |
| `text-style-everywhere-settings` | `packages/apps/Settings` |
| `update-kernel-clang-for-host-cc` | `vendor/rr` |
| `vendor-apn-list` | `vendor/rr` |

## `hardware/`

| Patch | Repo |
|---|---|
| `edo-resend-screen-brightness-at-boot` | `frameworks/base` |
| `sdm845-display-fix-newer-clang-compile-error` | `hardware/qcom-caf/sdm845/display` |
| `sdm845-display-signal-default-mode` | `hardware/qcom-caf/sdm845/display` |
| `sm8250-display-colormetadata-size-for-sony-blobs` | `hardware/qcom-caf/sm8250/display` |
| `sm8250-display-fix-newer-clang-compile-error` | `hardware/qcom-caf/sm8250/display` |
| `sony-modemconfig-fall-back-to-generic-ims` | `hardware/sony/SonyOpenTelephony` |
| `sony-modemconfig-no-notification` | `hardware/sony/SonyOpenTelephony` |

## `rr-asb/`

From Flamefire's `asb-YYYY-MM/` backport folders in [android_device_sony_lilac](https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches). Fixes from the 2023-03 to 2025-05 Android security bulletin backports that RR-Q (as of its
2026-09 sync) doesn't have. LineageOS 17.1 already has all of them, so the script only uses this
folder on RR-Q trees. These are the upstream commits (original authors and messages kept below
the `# PWD:` line). Three were adapted to RR's code: only where the hunks land changed, and their
commit messages say so. Names are `<repo>-<order>-<bulletin month>-<subject>`; each repo's
patches apply in that order.

| Repo | Fixes |
|---|---|
| `frameworks/base` | 01 AccountManagerService session timeout (2024-03, adapted); 02 app pinning on a locked task; 03 non-system uids using "android" as calling package; 04 core uids registering receivers as "android"; 05 callingPackage null check; 06 assistant force stop; 07 normalize home intent; 08 biometric-protected packages list (adapted) |
| `frameworks/opt/net/wifi` | 01 size check for IP config |
| `packages/apps/Settings` | 01 biometric authentication for package modification (adapted; needs `frameworks/base` 08); 02 NLS component name check |
| `packages/services/Telecomm` | 01 account icon profile boundary (2023-12); 02 cross-account user icon validation (2025-03, needs 01) |
| `system/bt` and `vendor/qcom/opensource/commonsys/system/bt` | the same three in each copy: 01 SMP authentication bypass; 02 OOB read in `bta_av_setconfig_rej`; 03 OOB read in `add_attr` |

Unless marked otherwise, all are from the 2025-05 bulletin. The "Bump Security String" commits
are left out: RR-Q's security patch level stays at what RR sets (2024-07-05). It also carries some
later fixes, so change `PLATFORM_SECURITY_PATCH` in `build/make/core/version_defaults.mk`
yourself if you want the string to move.

## Credits

From Alexander Grund's (Flamefire) [android_device_sony_lilac `patches/`](https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches), in some cases
updated or adapted since:

- `base/`: add-missing-nothrow, add-network-stack-permission, allow-whitelisting-of-default-apps, dont-assume-default-apps-are-whitelisted, dont-export-libm-libc-symbols, fix_audit2allow, fix-class-templates, fix-fallthrough-in-keymaster, fix-llvm-unwind-warning-and-findUnwindSections, fix-messaging-doze, fix-native-vulkan, fix-RVO-in-bandwidthcontroller, fix-self-assign-in-libnetdbpf, fix-setLocked-signature, make-hidl_enum_values-inline, make-stub-symbols-visible, remove-fallthrough-warning, remove_log_check, show-adb-root-option, suppress-bool-operation-warning, update-abi-dumps, update-clang, update-cpp-define-generator, use-uxtw-instead-of-lsl-for-asm, workaround_egl_lib_symbols
- `lineage/` and `rr/`: allow-newer-kernel-clang, fix_charge_sound_uri (17.1), fix-custom-apn-script, remove-updater, update-kernel-clang-for-host-cc
- `rr-asb/`: all of them, from his `asb-2023-12` .. `asb-2025-05` folders (three re-anchored for RR-Q)
- `applyPatches.sh`: based on his script of the same name (the `# PWD:` format, skip detection)

The rest are our own, or upstream commits ported from later LineageOS branches (their
descriptions say which).
