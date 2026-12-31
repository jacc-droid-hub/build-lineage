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
| `audioflinger-volume-by-one-effect` | `frameworks/av` |
| `audiofx-car-preset` | `packages/apps/AudioFX` |
| `audiofx-louder-limiter` | `frameworks/av` |
| `audiofx-louder-switch` | `packages/apps/AudioFX` |
| `audiofx-off-by-default` | `packages/apps/AudioFX` |
| `audiofx-status-icon` | `packages/apps/AudioFX` |
| `audiofx-survive-song-restart` | `packages/apps/AudioFX` |
| `audiofx-tell-fm-radio` | `packages/apps/AudioFX` |
| `audiofx-watch-for-ended-players` | `packages/apps/AudioFX` |
| `battery-usage-counted-charge` | `frameworks/base` |
| `battery-charge-counter-follows-level` | `system/core` |
| `battery-usage-shares-of-100` | `packages/apps/Settings` |
| `bluetooth-find-media-metrics-sepolicy` | `system/sepolicy` |
| `bluetooth-icon-when-on` | `frameworks/base` |
| `bluetooth-learn-formats-when-peer-connects` | `system/bt` |
| `bluetooth-receive-music-app` | `packages/apps/Bluetooth` |
| `boot-animation-lower-resolution` | `frameworks/base` |
| `bluetooth-receive-music-ldac-decoder` | `external/libldac` |
| `bluetooth-receive-music-settings` | `packages/apps/Settings` |
| `bluetooth-receive-music-stack` | `system/bt` |
| `bluetooth-receive-music-stack-ldac` | `system/bt` |
| `bluetooth-receive-music-with-aptx-opus` | `system/bt` |
| `bluetooth-receive-through-fast-output` | `system/bt` |
| `bluetooth-send-opus-beside-offload-framework` | `frameworks/base` |
| `bluetooth-send-opus-beside-offload-stack` | `system/bt` |
| `bluetooth-shorter-audio-queue` | `hardware/interfaces` |
| `bluetooth-with-opus-app` | `packages/apps/Bluetooth` |
| `bluetooth-with-opus-framework` | `frameworks/base` |
| `bluetooth-with-opus-settings` | `packages/apps/Settings` |
| `classic-power-menu-framework` | `frameworks/base` |
| `classic-power-menu-lineage-sdk` | `lineage-sdk` |
| `classic-power-menu-lineageparts` | `packages/apps/LineageParts` |
| `default-video-calling-off` | `frameworks/opt/net/ims` |
| `dialer-declare-dialer-origin-permission` | `packages/apps/Dialer` |
| `dont-assume-default-apps-are-whitelisted` | `frameworks/base` |
| `equalizer-notice-system-only` | `frameworks/base` |
| `fix_audit2allow` | `external/selinux` |
| `fix-class-templates` | `libnativehelper` |
| `fix-fallthrough-in-keymaster` | `system/keymaster` |
| `fix-llvm-unwind-findUnwindSections` | `external/libunwind_llvm` |
| `fix-messaging-doze` | `packages/apps/Messaging` |
| `fix-native-vulkan` | `frameworks/native` |
| `fix-netd-bpf-tcp-flag-size` | `system/netd` |
| `fix-RVO-in-bandwidthcontroller` | `system/netd` |
| `fix-self-assign-in-libnetdbpf` | `system/netd` |
| `fix-setLocked-signature` | `system/libhidl` |
| `fix-veritykeyid-with-openssl3` | `build/make` |
| `fm2-dark-mode` | `vendor/qcom/opensource/fm-commonsys` |
| `fm2-fix-crash-when-turned-off` | `vendor/qcom/opensource/fm-commonsys` |
| `fm2-play-through-effects` | `vendor/qcom/opensource/fm-commonsys` |
| `fm2-station-info-messages` | `vendor/qcom/opensource/fm-commonsys` |
| `fm2-use-measured-signal` | `vendor/qcom/opensource/fm-commonsys` |
| `full-username-in-build-number` | `build/make` |
| `global-unknown-sources-framework` | `frameworks/base` |
| `global-unknown-sources-settings` | `packages/apps/Settings` |
| `hardening-bionic` | `bionic` |
| `hardening-camera2-privacy` | `packages/apps/Camera2` |
| `hardening-clock-from-network-time` | `frameworks/base` |
| `hardening-const-jni-tables-art` | `art` |
| `hardening-const-jni-tables-bluetooth` | `packages/apps/Bluetooth` |
| `hardening-const-jni-tables-framework` | `frameworks/base` |
| `hardening-const-jni-tables-libcore` | `libcore` |
| `hardening-const-jni-tables-nfc` | `packages/apps/Nfc` |
| `hardening-const-jni-tables-wifi` | `frameworks/opt/net/wifi` |
| `hardening-contacts-any-map-app` | `packages/apps/Contacts` |
| `hardening-contacts-no-google-prompts` | `packages/apps/Contacts` |
| `hardening-dialer-lookup-off` | `lineage-sdk` |
| `hardening-explicit-bzero-bionic` | `bionic` |
| `hardening-explicit-bzero-init` | `system/core` |
| `hardening-extra-user-limits` | `packages/apps/Settings` |
| `hardening-hide-build-serial` | `frameworks/base` |
| `hardening-lock-settings-auth-result` | `packages/apps/Settings` |
| `hardening-long-passwords-framework` | `frameworks/base` |
| `hardening-long-passwords-settings` | `packages/apps/Settings` |
| `hardening-mount-flags` | `system/core` |
| `hardening-no-play-nearby-devices` | `packages/apps/Settings` |
| `hardening-no-print-recommendations` | `build/make` |
| `hardening-old-apps-start-denied` | `packages/apps/PermissionController` |
| `hardening-protected-fs-sysctls` | `system/core` |
| `hardening-protected-fs-sysctls-sepolicy` | `system/sepolicy` |
| `hardening-review-new-apps-framework` | `frameworks/base` |
| `hardening-review-new-apps-native` | `frameworks/native` |
| `hardening-review-new-apps-permissioncontroller` | `packages/apps/PermissionController` |
| `hardening-review-new-apps-settings` | `packages/apps/Settings` |
| `iptables-wait-for-xtables-lock-by-default` | `external/iptables` |
| `keep-session-effects-when-output-closes` | `frameworks/av` |
| `launcher-transition-scale` | `packages/apps/Trebuchet` |
| `lineageparts-seekbar-step-buttons` | `packages/apps/LineageParts` |
| `livedisplay-sdm-reconnect-until-ready` | `hardware/lineage/livedisplay` |
| `livedisplay-sdm-saturation-threshold` | `hardware/lineage/livedisplay` |
| `live-wallpaper-stand-in-until-unlock` | `frameworks/base` |
| `livedisplay-sdm-factory-calibration` | `hardware/lineage/livedisplay` |
| `low-battery-shutdown-countdown` | `frameworks/base` |
| `make-hidl_enum_values-inline` | `system/tools/hidl` |
| `make-stub-symbols-visible` | `build/soong` |
| `messaging-fix-null-sim-name-crash` | `packages/apps/Messaging` |
| `more-battery-light-colors-framework` | `frameworks/base` |
| `more-battery-light-colors-lineage-sdk` | `lineage-sdk` |
| `more-battery-light-colors-lineageparts` | `packages/apps/LineageParts` |
| `more-battery-light-full-when-not-charging` | `lineage-sdk` |
| `more-battery-light-red-rule` | `lineage-sdk` |
| `netd-fall-back-to-iptables-without-bpf` | `system/netd` |
| `network-switch-timeout-30s` | `frameworks/base` |
| `networkstack-non-google-connectivity-check` | `packages/modules/NetworkStack` |
| `nfc-fix-hang-after-tag-removed` | `packages/apps/Nfc` |
| `nfc-nxp-config-file-by-property` | `hardware/nxp/nfc` |
| `nfc-sleep-cards-for-cxd224x` | `packages/apps/Nfc` |
| `ntp-ask-router-first-then-pool` | `frameworks/base` |
| `power-menu-emergency-and-lockdown-lineageparts` | `packages/apps/LineageParts` |
| `receive-music-follow-equaliser` | `packages/apps/Bluetooth` |
| `recovery-always-adb-and-ask` | `bootable/recovery` |
| `recovery-device-usb-ids` | `bootable/recovery` |
| `recovery-lineage16-style-menus` | `bootable/recovery` |
| `recovery-sdcard-event-buffer` | `bootable/recovery` |
| `recovery-touch-protocol-a-lift` | `bootable/recovery` |
| `remove_log_check` | `system/core` |
| `ringtone-picker-built-in` | `packages/apps/Settings` |
| `security-fixes-aac` | `external/aac` |
| `security-fixes-avb` | `external/avb` |
| `security-fixes-bionic-realloc` | `bionic` |
| `security-fixes-bitmap-rowbytes` | `frameworks/base` |
| `security-fixes-builtinprint` | `packages/services/BuiltInPrintService` |
| `security-fixes-cas` | `hardware/interfaces` |
| `security-fixes-contactsprovider` | `packages/providers/ContactsProvider` |
| `security-fixes-dng` | `external/dng_sdk` |
| `security-fixes-freetype` | `external/freetype` |
| `security-fixes-launcher-images` | `packages/apps/Trebuchet` |
| `security-fixes-libdm` | `system/core` |
| `security-fixes-libhevc` | `external/libhevc` |
| `security-fixes-libpng` | `external/libpng` |
| `security-fixes-mediaprovider` | `packages/providers/MediaProvider` |
| `security-fixes-messaging` | `packages/apps/Messaging` |
| `security-fixes-mms-service` | `packages/services/Mms` |
| `security-fixes-telecomm` | `packages/services/Telecomm` |
| `security-fixes-tremolo` | `external/tremolo` |
| `services-drop-provider-only-services` | `frameworks/base` |
| `settings-show-imei-without-meid` | `packages/apps/Settings` |
| `settings-show-injected-tiles-after-setup` | `packages/apps/Settings` |
| `settings-connectivity-check-switch` | `packages/apps/Settings` |
| `settings-stock-size-unlock-pattern` | `packages/apps/Settings` |
| `settings-usb-mass-storage-option` | `packages/apps/Settings` |
| `setupwizard-enable-wifi-only-once` | `packages/apps/SetupWizard` |
| `setupdesign-fillcontentlayout-max-size-setter` | `external/setupdesign` |
| `show-adb-root-option` | `packages/apps/Settings` |
| `show-bars-in-fullscreen-apps-framework` | `frameworks/base` |
| `show-bars-in-fullscreen-apps-native` | `frameworks/native` |
| `show-bars-in-fullscreen-apps-permissioncontroller` | `packages/apps/PermissionController` |
| `show-bars-in-fullscreen-apps-settings` | `packages/apps/Settings` |
| `systemui-fix-notification-crash-at-start` | `frameworks/base` |
| `systemui-legacy-recents-builtin` | `frameworks/base` |
| `systemui-skip-wallpaper-reveal-unless-display-sized` | `frameworks/base` |
| `systemui-stock-size-unlock-pattern` | `frameworks/base` |
| `telephony-sony-somchook-apn-profile` | `frameworks/opt/telephony` |
| `telephony-uicc-recheck-card-removed-before-prompt` | `frameworks/opt/telephony` |
| `telephony-sony-sim-detect` | `frameworks/opt/telephony` |
| `telephony-search-again-on-iwlan` | `frameworks/opt/telephony` |
| `telephony-single-sim-no-preferred-data-modem` | `frameworks/opt/telephony` |
| `settings-apn-radio-hitbox` | `packages/apps/Settings` |
| `telephonyprovider-reload-changed-apn-list` | `packages/providers/TelephonyProvider` |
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
| `assist-key-double-tap-framework` | `frameworks/base` |
| `assist-key-double-tap-lineage-sdk` | `lineage-sdk` |
| `assist-key-double-tap-lineageparts` | `packages/apps/LineageParts` |
| `configurable_fp_base` | `frameworks/base` |
| `configurable_fp_lineage-sdk` | `lineage-sdk` |
| `configurable_fp_Settings` | `packages/apps/Settings` |
| `fix_charge_sound_uri` | `frameworks/base` |
| `fix-custom-apn-script` | `vendor/lineage` |
| `hardening-browser-no-default-location` | `frameworks/base` |
| `hardening-keep-default-keyboard` | `packages/apps/Settings` |
| `hardening-qs-tiles-need-unlock` | `frameworks/base` |
| `hardening-supl-no-imsi` | `frameworks/base` |
| `microg-classic-signature-spoofing` | `frameworks/base` |
| `navbar-arrow-keys-keep-order` | `frameworks/base` |
| `remove-updater` | `vendor/lineage` |
| `secure-nfc-per-user-app` | `packages/apps/Nfc` |
| `secure-nfc-per-user-settings` | `packages/apps/Settings` |
| `security-fixes-binder-parcel` | `frameworks/native` |
| `security-fixes-bluetooth` | `system/bt` |
| `security-fixes-bluetooth-qti` | `vendor/qcom/opensource/commonsys/system/bt` |
| `security-fixes-documentsui` | `packages/apps/DocumentsUI` |
| `security-fixes-framework-from-rr` | `frameworks/base` |
| `security-fixes-framework-later` | `frameworks/base` |
| `security-fixes-media` | `frameworks/av` |
| `security-fixes-nfc` | `system/nfc` |
| `security-fixes-nfc-app` | `packages/apps/Nfc` |
| `security-fixes-settings` | `packages/apps/Settings` |
| `security-fixes-telephony` | `frameworks/opt/telephony` |
| `security-fixes-telephony-service` | `packages/services/Telephony` |
| `security-fixes-telephonyprovider` | `packages/providers/TelephonyProvider` |
| `settings-refresh-rate-ui-1-port-from-18.1` | `packages/apps/Settings` |
| `settings-refresh-rate-ui-2-fixes` | `packages/apps/Settings` |
| `settings-slider-for-animation-scales` | `packages/apps/Settings` |
| `sms-strict-queries` | `packages/providers/TelephonyProvider` |
| `surfaceflinger-show-refresh-rate-query` | `frameworks/native` |
| `vendor-apn-list` | `vendor/lineage` |
| `wifi-new-mac-every-time-framework` | `frameworks/base` |
| `wifi-new-mac-every-time-settings` | `packages/apps/Settings` |
| `wifi-new-mac-every-time-wifi` | `frameworks/opt/net/wifi` |

## `rr/`

| Patch | Repo |
|---|---|
| `audiofx-android-4x-switches` | `packages/apps/AudioFX` |
| `bar-colors-framework` | `frameworks/base` |
| `bar-colors-settings` | `packages/apps/Settings` |
| `battery-current-from-battery` | `system/core` |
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
| `hardening-keep-default-keyboard` | `packages/apps/Settings` |
| `hardening-qs-tiles-need-unlock` | `frameworks/base` |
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
| `remove-face-unlock` | `vendor/rr` |
| `remove-updater` | `vendor/rr` |
| `security-fixes-bluetooth` | `system/bt` |
| `security-fixes-bluetooth-qti` | `vendor/qcom/opensource/commonsys/system/bt` |
| `security-fixes-documentsui` | `packages/apps/DocumentsUI` |
| `security-fixes-framework-later` | `frameworks/base` |
| `security-fixes-media` | `frameworks/av` |
| `security-fixes-nfc` | `system/nfc` |
| `security-fixes-settings` | `packages/apps/Settings` |
| `security-fixes-telephony` | `frameworks/opt/telephony` |
| `security-fixes-telephonyprovider` | `packages/providers/TelephonyProvider` |
| `settings-color-picker-lineage-presets` | `packages/apps/Settings` |
| `settings-keep-animation-scales` | `packages/apps/Settings` |
| `settings-landscape-preview` | `packages/apps/Settings` |
| `settings-lineage-search-bar` | `packages/apps/Settings` |
| `settings-lineage-search-bar-results` | `packages/apps/SettingsIntelligence` |
| `settings-seekbar-buttons` | `packages/apps/Settings` |
| `settings-volte-vowifi-icon-preview` | `packages/apps/Settings` |
| `slim-recents-split-screen` | `frameworks/opt/slimrecent` |
| `sms-strict-queries` | `packages/providers/TelephonyProvider` |
| `sound-picker-remove-google` | `vendor/rr` |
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
| `ui-polish-fonts-date-framework` | `frameworks/base` |
| `ui-polish-fonts-date-settings` | `packages/apps/Settings` |
| `ui-polish-holo-framework` | `frameworks/base` |
| `ui-polish-holo-lineageparts` | `packages/apps/LineageParts` |
| `ui-polish-holo-overlays` | `packages/overlays/Resurrection` |
| `ui-polish-holo-settings` | `packages/apps/Settings` |
| `ui-polish-icon-tiles-framework` | `frameworks/base` |
| `ui-polish-icon-tiles-settings` | `packages/apps/Settings` |
| `ui-polish-privacy-indicators-framework` | `frameworks/base` |
| `ui-polish-privacy-indicators-settings` | `packages/apps/Settings` |
| `ui-polish-signal-icons-framework` | `frameworks/base` |
| `ui-polish-signal-icons-overlays` | `packages/overlays/Resurrection` |
| `ui-polish-status-bar-weather` | `frameworks/base` |
| `ui-polish-unknown-sources-icon` | `packages/apps/Settings` |
| `ui-radius-rectangle-overlays` | `packages/overlays/Resurrection` |
| `text-style-everywhere-framework` | `frameworks/base` |
| `text-style-everywhere-settings` | `packages/apps/Settings` |
| `vendor-apn-list` | `vendor/rr` |
| `wifi-new-mac-every-time-framework` | `frameworks/base` |
| `wifi-new-mac-every-time-settings` | `packages/apps/Settings` |
| `wifi-new-mac-every-time-wifi` | `frameworks/opt/net/wifi` |

### LineageOS patches RR Q doesn't need

Every patch in `lineage/` that has no version in `rr/` is listed here, so nothing gets missed when a patch
is added to only one of the ROMs.

| Patch in `lineage/` | Why it isn't in `rr/` |
|---|---|
| `advanced-restart-on-lockscreen-*` | RR's own power menu already shows these options when locked |
| `assist-key-double-tap-*` | RR has its own double tap for the assistant key |
| `fix_charge_sound_uri` | RR already has this fix |
| `hardening-browser-no-default-location`, `hardening-supl-no-imsi` | RR already does this |
| `microg-classic-signature-spoofing` | RR has signature spoofing built in; `rr/microg-fake-signinginfo` adds the newer part |
| `navbar-arrow-keys-keep-order` | RR's arrow keys have fixed left and right positions |
| `secure-nfc-per-user-*` | RR already has this |
| `security-fixes-binder-parcel`, `security-fixes-framework-from-rr`, `security-fixes-nfc-app`, `security-fixes-telephony-service` | RR already has these fixes |
| `settings-refresh-rate-ui-*`, `surfaceflinger-show-refresh-rate-query` | RR has its own refresh rate setting, which writes the same values at startup |
| `settings-slider-for-animation-scales` | taken from RR; `rr/settings-keep-animation-scales` has the other half |

## `hardware/`

| Patch | Repo |
|---|---|
| `edo-resend-screen-brightness-at-boot` | `frameworks/base` |
| `sdm845-display-fix-newer-clang-compile-error` | `hardware/qcom-caf/sdm845/display` |
| `sdm845-display-signal-default-mode` | `hardware/qcom-caf/sdm845/display` |
| `sm8250-audio-no-bluetooth-scrambling` | `hardware/qcom-caf/sm8250/audio` |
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

- `base/`: add-missing-nothrow, add-network-stack-permission, allow-whitelisting-of-default-apps, dont-assume-default-apps-are-whitelisted, fix_audit2allow, fix-class-templates, fix-fallthrough-in-keymaster, fix-llvm-unwind-findUnwindSections, fix-messaging-doze, fix-native-vulkan, fix-RVO-in-bandwidthcontroller, fix-self-assign-in-libnetdbpf, fix-setLocked-signature, make-hidl_enum_values-inline, make-stub-symbols-visible, remove_log_check, show-adb-root-option, update-cpp-define-generator, use-uxtw-instead-of-lsl-for-asm, workaround_egl_lib_symbols
- `lineage/` and `rr/`: fix_charge_sound_uri (17.1), fix-custom-apn-script, remove-updater
- `rr-asb/`: all of them, from his `asb-2023-12` .. `asb-2025-05` folders (three re-anchored for RR-Q)
- `applyPatches.sh`: based on his script of the same name (the `# PWD:` format, skip detection)

The `hardening-*` patches are from [lin17-microg](https://github.com/lin17-microg), which took most
of them from [GrapheneOS](https://github.com/GrapheneOS). Each patch's header says which. The mobile
data part of `hardening-qs-tiles-need-unlock`, and the Camera2, Contacts and print patches, are from
[lin18-microG](https://codeberg.org/lin18-microG).

The `security-fixes-*` patches are Android security fixes that LineageOS 18.1 and Resurrection Remix Q
took after LineageOS 17.1 ended, put together per repo. `sms-strict-queries`, `secure-nfc-per-user-*`,
`equalizer-notice-system-only` and `ringtone-picker-built-in` are fixes from there that change how apps
behave, so each has its own patch and can be left out.

The rest are our own, or upstream commits ported from later LineageOS branches (their
descriptions say which).
