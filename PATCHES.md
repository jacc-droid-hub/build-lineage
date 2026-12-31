# Patches

Source patches for LineageOS 17.1 and RR-Q (Android 10). One branch serves both ROMs. See
[README.md](README.md) for the full build steps.

Apply after `repo sync`:

```bash
bash build-lineage/applyPatches.sh --dry-run   # check only, changes nothing
bash build-lineage/applyPatches.sh             # apply
bash build-lineage/applyPatches.sh --clean     # git reset --hard + clean every repo a patch touches
```

Patches that are already applied are skipped, so it's safe to run again.

| Folder | What | Patches |
|---|---|---|
| [`fixes/`](#bug-fixes-fixes) | Things that were broken in Android, LineageOS or RR-Q itself | 60 |
| [`security/`](#security-and-privacy-security) | Android security fixes these ROMs never got (`security-fixes-*`), extra hardening (`hardening-*`), and privacy options such as a new MAC address for every Wi-Fi connection | 110 |
| [`features/`](#new-features-features) | New functions, options and changed defaults | 82 |
| [`look/`](#look-look) | Only changes how things look | 41 |
| [`sony/`](#sony-phones-sony) | Workarounds for Sony's own hardware, files and modem setup | 9 |
| [`build/`](#building-build) | Compile fixes, build tools, and what is left out of the ROM | 25 |

Inside each, `base/` is for both ROMs, `lineage/` only for LineageOS 17.1 and `rr/` only for RR-Q. The
script picks the right ones for the tree. It applies `base/` first, then `lineage/` or `rr/`, then
`security/rr-asb/`, each across all the categories by file name. Some patches need another one
first, and that order takes care of it, so the category a patch is in never matters.

Every patch starts with `# PWD: <repo>` and a short description of what it fixes.

Many of these come from [Flamefire's lilac patches](https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches); see [Credits](#credits).

`vendor-apn-list` (in `fixes/`) is generated: it swaps the ROM's APN list for the one
newer LineageOS builds from [vendor/apn](https://github.com/LineageOS/android_vendor_apn).
Networks that list has nothing for keep the ROM's old entries, then `extra-apns.xml` (the Sony
XZ1C's old custom list, formerly yoshino-common's `CUSTOM_APNS_FILE`) fills in any network still
missing. To refresh it from a newer vendor/apn:

```bash
git clone https://github.com/LineageOS/android_vendor_apn
bash build-lineage/updateApns.sh android_vendor_apn ~/android/lineage-17 ~/android/rr-q
```

## Bug fixes: `fixes/`

Things that were broken in Android, LineageOS or RR-Q itself: crashes, wrong readings, lost settings, missing APNs.
Some are for one Qualcomm chip (`sm8250-*`) and only touch that chip's code.

| Patch | ROM | Repo |
|---|---|---|
| [`add-network-stack-permission`](fixes/base/add-network-stack-permission.patch) | both | `packages/modules/NetworkStack` |
| [`allow-fsck-exfat-read-only-check`](fixes/base/allow-fsck-exfat-read-only-check.patch) | both | `system/sepolicy` |
| [`allow-whitelisting-of-default-apps`](fixes/base/allow-whitelisting-of-default-apps.patch) | both | `packages/apps/Settings` |
| [`audioflinger-volume-by-one-effect`](fixes/base/audioflinger-volume-by-one-effect.patch) | both | `frameworks/av` |
| [`audiofx-survive-song-restart`](fixes/base/audiofx-survive-song-restart.patch) | both | `packages/apps/AudioFX` |
| [`audiofx-watch-for-ended-players`](fixes/base/audiofx-watch-for-ended-players.patch) | both | `packages/apps/AudioFX` |
| [`battery-charge-counter-follows-level`](fixes/base/battery-charge-counter-follows-level.patch) | both | `system/core` |
| [`battery-current-from-battery`](fixes/rr/battery-current-from-battery.patch) | RR-Q | `system/core` |
| [`battery-usage-counted-charge`](fixes/base/battery-usage-counted-charge.patch) | both | `frameworks/base` |
| [`battery-usage-shares-of-100`](fixes/base/battery-usage-shares-of-100.patch) | both | `packages/apps/Settings` |
| [`bluetooth-find-media-metrics-sepolicy`](fixes/base/bluetooth-find-media-metrics-sepolicy.patch) | both | `system/sepolicy` |
| [`bluetooth-learn-formats-when-peer-connects`](fixes/base/bluetooth-learn-formats-when-peer-connects.patch) | both | `system/bt` |
| [`boot-animation-lower-resolution`](fixes/base/boot-animation-lower-resolution.patch) | both | `frameworks/base` |
| [`dialer-declare-dialer-origin-permission`](fixes/base/dialer-declare-dialer-origin-permission.patch) | both | `packages/apps/Dialer` |
| [`dont-assume-default-apps-are-whitelisted`](fixes/base/dont-assume-default-apps-are-whitelisted.patch) | both | `frameworks/base` |
| [`fix-customtile-npe`](fixes/rr/fix-customtile-npe.patch) | RR-Q | `frameworks/base` |
| [`fix-messaging-doze`](fixes/base/fix-messaging-doze.patch) | both | `packages/apps/Messaging` |
| [`fix-multi-icon-pack`](fixes/rr/fix-multi-icon-pack.patch) | RR-Q | `packages/overlays/Resurrection` |
| [`fix-navbar-button-mode`](fixes/rr/fix-navbar-button-mode.patch) | RR-Q | `frameworks/base` |
| [`fix-qstilehost-isstock-npe`](fixes/rr/fix-qstilehost-isstock-npe.patch) | RR-Q | `frameworks/base` |
| [`fix-systemui-crashes`](fixes/rr/fix-systemui-crashes.patch) | RR-Q | `frameworks/base` |
| [`fix_charge_sound_uri`](fixes/lineage/fix_charge_sound_uri.patch) | LineageOS | `frameworks/base` |
| [`fm2-fix-crash-when-turned-off`](fixes/base/fm2-fix-crash-when-turned-off.patch) | both | `vendor/qcom/opensource/fm-commonsys` |
| [`fm2-use-measured-signal`](fixes/base/fm2-use-measured-signal.patch) | both | `vendor/qcom/opensource/fm-commonsys` |
| [`iptables-wait-for-xtables-lock-by-default`](fixes/base/iptables-wait-for-xtables-lock-by-default.patch) | both | `external/iptables` |
| [`keep-session-effects-when-output-closes`](fixes/base/keep-session-effects-when-output-closes.patch) | both | `frameworks/av` |
| [`launcher-transition-scale`](fixes/base/launcher-transition-scale.patch) | both | `packages/apps/Trebuchet` |
| [`live-wallpaper-stand-in-until-unlock`](fixes/base/live-wallpaper-stand-in-until-unlock.patch) | both | `frameworks/base` |
| [`livedisplay-sdm-reconnect-until-ready`](fixes/base/livedisplay-sdm-reconnect-until-ready.patch) | both | `hardware/lineage/livedisplay` |
| [`livedisplay-sdm-saturation-threshold`](fixes/base/livedisplay-sdm-saturation-threshold.patch) | both | `hardware/lineage/livedisplay` |
| [`lock-screen-fixes-framework`](fixes/rr/lock-screen-fixes-framework.patch) | RR-Q | `frameworks/base` |
| [`lock-screen-fixes-settings`](fixes/rr/lock-screen-fixes-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`messaging-fix-null-sim-name-crash`](fixes/base/messaging-fix-null-sim-name-crash.patch) | both | `packages/apps/Messaging` |
| [`navbar-arrow-keys-keep-order`](fixes/lineage/navbar-arrow-keys-keep-order.patch) | LineageOS | `frameworks/base` |
| [`netd-fall-back-to-iptables-without-bpf`](fixes/base/netd-fall-back-to-iptables-without-bpf.patch) | both | `system/netd` |
| [`network-switch-timeout-30s`](fixes/base/network-switch-timeout-30s.patch) | both | `frameworks/base` |
| [`nfc-fix-hang-after-tag-removed`](fixes/base/nfc-fix-hang-after-tag-removed.patch) | both | `packages/apps/Nfc` |
| [`old-colormetadata-size-switch-build`](fixes/lineage/old-colormetadata-size-switch-build.patch) | LineageOS | `vendor/lineage` |
| [`old-colormetadata-size-switch-build`](fixes/rr/old-colormetadata-size-switch-build.patch) | RR-Q | `vendor/rr` |
| [`recovery-sdcard-event-buffer`](fixes/base/recovery-sdcard-event-buffer.patch) | both | `bootable/recovery` |
| [`recovery-touch-protocol-a-lift`](fixes/base/recovery-touch-protocol-a-lift.patch) | both | `bootable/recovery` |
| [`settings-apn-radio-hitbox`](fixes/base/settings-apn-radio-hitbox.patch) | both | `packages/apps/Settings` |
| [`settings-keep-animation-scales`](fixes/rr/settings-keep-animation-scales.patch) | RR-Q | `packages/apps/Settings` |
| [`settings-show-imei-without-meid`](fixes/base/settings-show-imei-without-meid.patch) | both | `packages/apps/Settings` |
| [`settings-show-injected-tiles-after-setup`](fixes/base/settings-show-injected-tiles-after-setup.patch) | both | `packages/apps/Settings` |
| [`setupwizard-enable-wifi-only-once`](fixes/base/setupwizard-enable-wifi-only-once.patch) | both | `packages/apps/SetupWizard` |
| [`sm8250-audio-no-bluetooth-scrambling`](fixes/base/sm8250-audio-no-bluetooth-scrambling.patch) | both | `hardware/qcom-caf/sm8250/audio` |
| [`sm8250-display-old-colormetadata-size-switch`](fixes/base/sm8250-display-old-colormetadata-size-switch.patch) | both | `hardware/qcom-caf/sm8250/display` |
| [`systemui-fix-notification-crash-at-start`](fixes/base/systemui-fix-notification-crash-at-start.patch) | both | `frameworks/base` |
| [`systemui-skip-wallpaper-reveal-unless-display-sized`](fixes/base/systemui-skip-wallpaper-reveal-unless-display-sized.patch) | both | `frameworks/base` |
| [`systemui-wallpaper-reveal-use-stop-duration`](fixes/rr/systemui-wallpaper-reveal-use-stop-duration.patch) | RR-Q | `frameworks/base` |
| [`telephony-search-again-on-iwlan`](fixes/base/telephony-search-again-on-iwlan.patch) | both | `frameworks/opt/telephony` |
| [`telephony-single-sim-no-preferred-data-modem`](fixes/base/telephony-single-sim-no-preferred-data-modem.patch) | both | `frameworks/opt/telephony` |
| [`telephony-uicc-recheck-card-removed-before-prompt`](fixes/base/telephony-uicc-recheck-card-removed-before-prompt.patch) | both | `frameworks/opt/telephony` |
| [`telephonyprovider-reload-changed-apn-list`](fixes/base/telephonyprovider-reload-changed-apn-list.patch) | both | `packages/providers/TelephonyProvider` |
| [`ui-polish-status-bar-weather`](fixes/rr/ui-polish-status-bar-weather.patch) | RR-Q | `frameworks/base` |
| [`vendor-apn-list`](fixes/lineage/vendor-apn-list.patch) | LineageOS | `vendor/lineage` |
| [`vendor-apn-list`](fixes/rr/vendor-apn-list.patch) | RR-Q | `vendor/rr` |
| [`vold-skip-exfat-fsck-when-clean`](fixes/base/vold-skip-exfat-fsck-when-clean.patch) | both | `system/vold` |
| [`workaround_egl_lib_symbols`](fixes/base/workaround_egl_lib_symbols.patch) | both | `frameworks/native` |

## Security and privacy: `security/`

Android security fixes these ROMs never got (`security-fixes-*`), extra hardening (`hardening-*`), and privacy options such as a new MAC address for every Wi-Fi connection.

| Patch | ROM | Repo |
|---|---|---|
| [`equalizer-notice-system-only`](security/base/equalizer-notice-system-only.patch) | both | `frameworks/base` |
| [`hardening-bionic`](security/base/hardening-bionic.patch) | both | `bionic` |
| [`hardening-browser-no-default-location`](security/lineage/hardening-browser-no-default-location.patch) | LineageOS | `frameworks/base` |
| [`hardening-camera2-privacy`](security/base/hardening-camera2-privacy.patch) | both | `packages/apps/Camera2` |
| [`hardening-clock-from-network-time`](security/base/hardening-clock-from-network-time.patch) | both | `frameworks/base` |
| [`hardening-const-jni-tables-art`](security/base/hardening-const-jni-tables-art.patch) | both | `art` |
| [`hardening-const-jni-tables-bluetooth`](security/base/hardening-const-jni-tables-bluetooth.patch) | both | `packages/apps/Bluetooth` |
| [`hardening-const-jni-tables-framework`](security/base/hardening-const-jni-tables-framework.patch) | both | `frameworks/base` |
| [`hardening-const-jni-tables-libcore`](security/base/hardening-const-jni-tables-libcore.patch) | both | `libcore` |
| [`hardening-const-jni-tables-nfc`](security/base/hardening-const-jni-tables-nfc.patch) | both | `packages/apps/Nfc` |
| [`hardening-const-jni-tables-wifi`](security/base/hardening-const-jni-tables-wifi.patch) | both | `frameworks/opt/net/wifi` |
| [`hardening-contacts-any-map-app`](security/base/hardening-contacts-any-map-app.patch) | both | `packages/apps/Contacts` |
| [`hardening-contacts-no-google-prompts`](security/base/hardening-contacts-no-google-prompts.patch) | both | `packages/apps/Contacts` |
| [`hardening-dialer-lookup-off`](security/base/hardening-dialer-lookup-off.patch) | both | `lineage-sdk` |
| [`hardening-explicit-bzero-bionic`](security/base/hardening-explicit-bzero-bionic.patch) | both | `bionic` |
| [`hardening-explicit-bzero-init`](security/base/hardening-explicit-bzero-init.patch) | both | `system/core` |
| [`hardening-extra-user-limits`](security/base/hardening-extra-user-limits.patch) | both | `packages/apps/Settings` |
| [`hardening-hide-build-serial`](security/base/hardening-hide-build-serial.patch) | both | `frameworks/base` |
| [`hardening-keep-default-keyboard`](security/lineage/hardening-keep-default-keyboard.patch) | LineageOS | `packages/apps/Settings` |
| [`hardening-keep-default-keyboard`](security/rr/hardening-keep-default-keyboard.patch) | RR-Q | `packages/apps/Settings` |
| [`hardening-lock-settings-auth-result`](security/base/hardening-lock-settings-auth-result.patch) | both | `packages/apps/Settings` |
| [`hardening-long-passwords-framework`](security/base/hardening-long-passwords-framework.patch) | both | `frameworks/base` |
| [`hardening-long-passwords-settings`](security/base/hardening-long-passwords-settings.patch) | both | `packages/apps/Settings` |
| [`hardening-mount-flags`](security/base/hardening-mount-flags.patch) | both | `system/core` |
| [`hardening-no-play-nearby-devices`](security/base/hardening-no-play-nearby-devices.patch) | both | `packages/apps/Settings` |
| [`hardening-no-print-recommendations`](security/base/hardening-no-print-recommendations.patch) | both | `build/make` |
| [`hardening-old-apps-start-denied`](security/base/hardening-old-apps-start-denied.patch) | both | `packages/apps/PermissionController` |
| [`hardening-protected-fs-sysctls-sepolicy`](security/base/hardening-protected-fs-sysctls-sepolicy.patch) | both | `system/sepolicy` |
| [`hardening-protected-fs-sysctls`](security/base/hardening-protected-fs-sysctls.patch) | both | `system/core` |
| [`hardening-qs-tiles-need-unlock`](security/lineage/hardening-qs-tiles-need-unlock.patch) | LineageOS | `frameworks/base` |
| [`hardening-qs-tiles-need-unlock`](security/rr/hardening-qs-tiles-need-unlock.patch) | RR-Q | `frameworks/base` |
| [`hardening-review-new-apps-framework`](security/base/hardening-review-new-apps-framework.patch) | both | `frameworks/base` |
| [`hardening-review-new-apps-native`](security/base/hardening-review-new-apps-native.patch) | both | `frameworks/native` |
| [`hardening-review-new-apps-permissioncontroller`](security/base/hardening-review-new-apps-permissioncontroller.patch) | both | `packages/apps/PermissionController` |
| [`hardening-review-new-apps-settings`](security/base/hardening-review-new-apps-settings.patch) | both | `packages/apps/Settings` |
| [`hardening-supl-no-imsi`](security/lineage/hardening-supl-no-imsi.patch) | LineageOS | `frameworks/base` |
| [`networkstack-non-google-connectivity-check`](security/base/networkstack-non-google-connectivity-check.patch) | both | `packages/modules/NetworkStack` |
| [`remove-face-unlock`](security/rr/remove-face-unlock.patch) | RR-Q | `vendor/rr` |
| [`ringtone-picker-built-in`](security/base/ringtone-picker-built-in.patch) | both | `packages/apps/Settings` |
| [`secure-nfc-per-user-app`](security/lineage/secure-nfc-per-user-app.patch) | LineageOS | `packages/apps/Nfc` |
| [`secure-nfc-per-user-settings`](security/lineage/secure-nfc-per-user-settings.patch) | LineageOS | `packages/apps/Settings` |
| [`security-fixes-aac`](security/base/security-fixes-aac.patch) | both | `external/aac` |
| [`security-fixes-avb`](security/base/security-fixes-avb.patch) | both | `external/avb` |
| [`security-fixes-binder-parcel`](security/lineage/security-fixes-binder-parcel.patch) | LineageOS | `frameworks/native` |
| [`security-fixes-bionic-realloc`](security/base/security-fixes-bionic-realloc.patch) | both | `bionic` |
| [`security-fixes-bitmap-rowbytes`](security/base/security-fixes-bitmap-rowbytes.patch) | both | `frameworks/base` |
| [`security-fixes-bluetooth-qti`](security/lineage/security-fixes-bluetooth-qti.patch) | LineageOS | `vendor/qcom/opensource/commonsys/system/bt` |
| [`security-fixes-bluetooth-qti`](security/rr/security-fixes-bluetooth-qti.patch) | RR-Q | `vendor/qcom/opensource/commonsys/system/bt` |
| [`security-fixes-bluetooth`](security/lineage/security-fixes-bluetooth.patch) | LineageOS | `system/bt` |
| [`security-fixes-bluetooth`](security/rr/security-fixes-bluetooth.patch) | RR-Q | `system/bt` |
| [`security-fixes-builtinprint`](security/base/security-fixes-builtinprint.patch) | both | `packages/services/BuiltInPrintService` |
| [`security-fixes-cas`](security/base/security-fixes-cas.patch) | both | `hardware/interfaces` |
| [`security-fixes-contactsprovider`](security/base/security-fixes-contactsprovider.patch) | both | `packages/providers/ContactsProvider` |
| [`security-fixes-dng`](security/base/security-fixes-dng.patch) | both | `external/dng_sdk` |
| [`security-fixes-documentsui`](security/lineage/security-fixes-documentsui.patch) | LineageOS | `packages/apps/DocumentsUI` |
| [`security-fixes-documentsui`](security/rr/security-fixes-documentsui.patch) | RR-Q | `packages/apps/DocumentsUI` |
| [`security-fixes-framework-from-rr`](security/lineage/security-fixes-framework-from-rr.patch) | LineageOS | `frameworks/base` |
| [`security-fixes-framework-later`](security/lineage/security-fixes-framework-later.patch) | LineageOS | `frameworks/base` |
| [`security-fixes-framework-later`](security/rr/security-fixes-framework-later.patch) | RR-Q | `frameworks/base` |
| [`security-fixes-freetype`](security/base/security-fixes-freetype.patch) | both | `external/freetype` |
| [`security-fixes-launcher-images`](security/base/security-fixes-launcher-images.patch) | both | `packages/apps/Trebuchet` |
| [`security-fixes-libdm`](security/base/security-fixes-libdm.patch) | both | `system/core` |
| [`security-fixes-libhevc`](security/base/security-fixes-libhevc.patch) | both | `external/libhevc` |
| [`security-fixes-libpng`](security/base/security-fixes-libpng.patch) | both | `external/libpng` |
| [`security-fixes-media`](security/lineage/security-fixes-media.patch) | LineageOS | `frameworks/av` |
| [`security-fixes-media`](security/rr/security-fixes-media.patch) | RR-Q | `frameworks/av` |
| [`security-fixes-mediaprovider`](security/base/security-fixes-mediaprovider.patch) | both | `packages/providers/MediaProvider` |
| [`security-fixes-messaging`](security/base/security-fixes-messaging.patch) | both | `packages/apps/Messaging` |
| [`security-fixes-mms-service`](security/base/security-fixes-mms-service.patch) | both | `packages/services/Mms` |
| [`security-fixes-nfc-app`](security/lineage/security-fixes-nfc-app.patch) | LineageOS | `packages/apps/Nfc` |
| [`security-fixes-nfc`](security/lineage/security-fixes-nfc.patch) | LineageOS | `system/nfc` |
| [`security-fixes-nfc`](security/rr/security-fixes-nfc.patch) | RR-Q | `system/nfc` |
| [`security-fixes-settings`](security/lineage/security-fixes-settings.patch) | LineageOS | `packages/apps/Settings` |
| [`security-fixes-settings`](security/rr/security-fixes-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`security-fixes-telecomm`](security/base/security-fixes-telecomm.patch) | both | `packages/services/Telecomm` |
| [`security-fixes-telephony-service`](security/lineage/security-fixes-telephony-service.patch) | LineageOS | `packages/services/Telephony` |
| [`security-fixes-telephony`](security/lineage/security-fixes-telephony.patch) | LineageOS | `frameworks/opt/telephony` |
| [`security-fixes-telephony`](security/rr/security-fixes-telephony.patch) | RR-Q | `frameworks/opt/telephony` |
| [`security-fixes-telephonyprovider`](security/lineage/security-fixes-telephonyprovider.patch) | LineageOS | `packages/providers/TelephonyProvider` |
| [`security-fixes-telephonyprovider`](security/rr/security-fixes-telephonyprovider.patch) | RR-Q | `packages/providers/TelephonyProvider` |
| [`security-fixes-tremolo`](security/base/security-fixes-tremolo.patch) | both | `external/tremolo` |
| [`sms-strict-queries`](security/lineage/sms-strict-queries.patch) | LineageOS | `packages/providers/TelephonyProvider` |
| [`sms-strict-queries`](security/rr/sms-strict-queries.patch) | RR-Q | `packages/providers/TelephonyProvider` |
| [`ui-polish-privacy-indicators-framework`](security/rr/ui-polish-privacy-indicators-framework.patch) | RR-Q | `frameworks/base` |
| [`ui-polish-privacy-indicators-settings`](security/rr/ui-polish-privacy-indicators-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`wifi-new-mac-every-time-framework`](security/lineage/wifi-new-mac-every-time-framework.patch) | LineageOS | `frameworks/base` |
| [`wifi-new-mac-every-time-framework`](security/rr/wifi-new-mac-every-time-framework.patch) | RR-Q | `frameworks/base` |
| [`wifi-new-mac-every-time-settings`](security/lineage/wifi-new-mac-every-time-settings.patch) | LineageOS | `packages/apps/Settings` |
| [`wifi-new-mac-every-time-settings`](security/rr/wifi-new-mac-every-time-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`wifi-new-mac-every-time-wifi`](security/lineage/wifi-new-mac-every-time-wifi.patch) | LineageOS | `frameworks/opt/net/wifi` |
| [`wifi-new-mac-every-time-wifi`](security/rr/wifi-new-mac-every-time-wifi.patch) | RR-Q | `frameworks/opt/net/wifi` |

### Bulletin fixes for RR-Q: `security/rr-asb/`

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

## New features: `features/`

New functions, options and changed defaults.

| Patch | ROM | Repo |
|---|---|---|
| [`advanced-restart-on-lockscreen-lineage-sdk`](features/lineage/advanced-restart-on-lockscreen-lineage-sdk.patch) | LineageOS | `lineage-sdk` |
| [`advanced-restart-on-lockscreen-Settings`](features/lineage/advanced-restart-on-lockscreen-Settings.patch) | LineageOS | `packages/apps/Settings` |
| [`assist-key-double-tap-framework`](features/lineage/assist-key-double-tap-framework.patch) | LineageOS | `frameworks/base` |
| [`assist-key-double-tap-lineage-sdk`](features/lineage/assist-key-double-tap-lineage-sdk.patch) | LineageOS | `lineage-sdk` |
| [`assist-key-double-tap-lineageparts`](features/lineage/assist-key-double-tap-lineageparts.patch) | LineageOS | `packages/apps/LineageParts` |
| [`audiofx-car-preset`](features/base/audiofx-car-preset.patch) | both | `packages/apps/AudioFX` |
| [`audiofx-louder-limiter`](features/base/audiofx-louder-limiter.patch) | both | `frameworks/av` |
| [`audiofx-louder-switch`](features/base/audiofx-louder-switch.patch) | both | `packages/apps/AudioFX` |
| [`audiofx-off-by-default`](features/base/audiofx-off-by-default.patch) | both | `packages/apps/AudioFX` |
| [`audiofx-status-icon`](features/base/audiofx-status-icon.patch) | both | `packages/apps/AudioFX` |
| [`audiofx-tell-fm-radio`](features/base/audiofx-tell-fm-radio.patch) | both | `packages/apps/AudioFX` |
| [`bluetooth-receive-music-app`](features/base/bluetooth-receive-music-app.patch) | both | `packages/apps/Bluetooth` |
| [`bluetooth-receive-music-ldac-decoder`](features/base/bluetooth-receive-music-ldac-decoder.patch) | both | `external/libldac` |
| [`bluetooth-receive-music-settings`](features/base/bluetooth-receive-music-settings.patch) | both | `packages/apps/Settings` |
| [`bluetooth-receive-music-stack-ldac`](features/base/bluetooth-receive-music-stack-ldac.patch) | both | `system/bt` |
| [`bluetooth-receive-music-stack`](features/base/bluetooth-receive-music-stack.patch) | both | `system/bt` |
| [`bluetooth-receive-music-with-aptx-opus`](features/base/bluetooth-receive-music-with-aptx-opus.patch) | both | `system/bt` |
| [`bluetooth-receive-through-fast-output`](features/base/bluetooth-receive-through-fast-output.patch) | both | `system/bt` |
| [`bluetooth-send-opus-beside-offload-framework`](features/base/bluetooth-send-opus-beside-offload-framework.patch) | both | `frameworks/base` |
| [`bluetooth-send-opus-beside-offload-stack`](features/base/bluetooth-send-opus-beside-offload-stack.patch) | both | `system/bt` |
| [`bluetooth-shorter-audio-queue`](features/base/bluetooth-shorter-audio-queue.patch) | both | `hardware/interfaces` |
| [`bluetooth-with-opus-app`](features/base/bluetooth-with-opus-app.patch) | both | `packages/apps/Bluetooth` |
| [`bluetooth-with-opus-framework`](features/base/bluetooth-with-opus-framework.patch) | both | `frameworks/base` |
| [`bluetooth-with-opus-settings`](features/base/bluetooth-with-opus-settings.patch) | both | `packages/apps/Settings` |
| [`classic-power-menu-framework`](features/base/classic-power-menu-framework.patch) | both | `frameworks/base` |
| [`classic-power-menu-lineage-sdk`](features/base/classic-power-menu-lineage-sdk.patch) | both | `lineage-sdk` |
| [`classic-power-menu-lineageparts`](features/base/classic-power-menu-lineageparts.patch) | both | `packages/apps/LineageParts` |
| [`classic-power-menu-rr-reboot`](features/rr/classic-power-menu-rr-reboot.patch) | RR-Q | `frameworks/base` |
| [`classic-power-menu-rr-settings`](features/rr/classic-power-menu-rr-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`classic-power-menu-rr-switches`](features/rr/classic-power-menu-rr-switches.patch) | RR-Q | `frameworks/base` |
| [`configurable_fp_base`](features/lineage/configurable_fp_base.patch) | LineageOS | `frameworks/base` |
| [`configurable_fp_base`](features/rr/configurable_fp_base.patch) | RR-Q | `frameworks/base` |
| [`configurable_fp_lineage-sdk`](features/lineage/configurable_fp_lineage-sdk.patch) | LineageOS | `lineage-sdk` |
| [`configurable_fp_lineage-sdk`](features/rr/configurable_fp_lineage-sdk.patch) | RR-Q | `lineage-sdk` |
| [`configurable_fp_Settings`](features/lineage/configurable_fp_Settings.patch) | LineageOS | `packages/apps/Settings` |
| [`configurable_fp_Settings`](features/rr/configurable_fp_Settings.patch) | RR-Q | `packages/apps/Settings` |
| [`default-video-calling-off`](features/base/default-video-calling-off.patch) | both | `frameworks/opt/net/ims` |
| [`firewall-lan-base`](features/rr/firewall-lan-base.patch) | RR-Q | `frameworks/base` |
| [`firewall-lan-LineageParts`](features/rr/firewall-lan-LineageParts.patch) | RR-Q | `packages/apps/LineageParts` |
| [`firewall-lan-netd`](features/rr/firewall-lan-netd.patch) | RR-Q | `system/netd` |
| [`firewall-lan-Settings`](features/rr/firewall-lan-Settings.patch) | RR-Q | `packages/apps/Settings` |
| [`fm2-play-through-effects`](features/base/fm2-play-through-effects.patch) | both | `vendor/qcom/opensource/fm-commonsys` |
| [`fm2-station-info-messages`](features/base/fm2-station-info-messages.patch) | both | `vendor/qcom/opensource/fm-commonsys` |
| [`global-unknown-sources-framework`](features/base/global-unknown-sources-framework.patch) | both | `frameworks/base` |
| [`global-unknown-sources-settings`](features/base/global-unknown-sources-settings.patch) | both | `packages/apps/Settings` |
| [`lineageparts-seekbar-step-buttons`](features/base/lineageparts-seekbar-step-buttons.patch) | both | `packages/apps/LineageParts` |
| [`low-battery-shutdown-countdown`](features/base/low-battery-shutdown-countdown.patch) | both | `frameworks/base` |
| [`microg-classic-signature-spoofing`](features/lineage/microg-classic-signature-spoofing.patch) | LineageOS | `frameworks/base` |
| [`microg-fake-signinginfo`](features/rr/microg-fake-signinginfo.patch) | RR-Q | `frameworks/base` |
| [`more-battery-light-colors-framework`](features/base/more-battery-light-colors-framework.patch) | both | `frameworks/base` |
| [`more-battery-light-colors-lineage-sdk`](features/base/more-battery-light-colors-lineage-sdk.patch) | both | `lineage-sdk` |
| [`more-battery-light-colors-lineageparts`](features/base/more-battery-light-colors-lineageparts.patch) | both | `packages/apps/LineageParts` |
| [`more-battery-light-full-when-not-charging`](features/base/more-battery-light-full-when-not-charging.patch) | both | `lineage-sdk` |
| [`more-battery-light-red-rule`](features/base/more-battery-light-red-rule.patch) | both | `lineage-sdk` |
| [`ntp-ask-router-first-then-pool`](features/base/ntp-ask-router-first-then-pool.patch) | both | `frameworks/base` |
| [`power-menu-emergency-and-lockdown-lineageparts`](features/base/power-menu-emergency-and-lockdown-lineageparts.patch) | both | `packages/apps/LineageParts` |
| [`qs-system-info-multiple-framework`](features/rr/qs-system-info-multiple-framework.patch) | RR-Q | `frameworks/base` |
| [`qs-system-info-multiple-settings`](features/rr/qs-system-info-multiple-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`qs-system-info-sepolicy-edo-common`](features/rr/qs-system-info-sepolicy-edo-common.patch) | RR-Q | `device/sony/edo-common` |
| [`qs-system-info-sepolicy-nile-common`](features/rr/qs-system-info-sepolicy-nile-common.patch) | RR-Q | `device/sony/nile-common` |
| [`qs-system-info-sepolicy-tama-common`](features/rr/qs-system-info-sepolicy-tama-common.patch) | RR-Q | `device/sony/tama-common` |
| [`qs-system-info-sepolicy-yoshino-common`](features/rr/qs-system-info-sepolicy-yoshino-common.patch) | RR-Q | `device/sony/yoshino-common` |
| [`receive-music-follow-equaliser`](features/base/receive-music-follow-equaliser.patch) | both | `packages/apps/Bluetooth` |
| [`recents-style-framework`](features/rr/recents-style-framework.patch) | RR-Q | `frameworks/base` |
| [`recents-style-settings`](features/rr/recents-style-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`recovery-always-adb-and-ask`](features/base/recovery-always-adb-and-ask.patch) | both | `bootable/recovery` |
| [`recovery-device-usb-ids`](features/base/recovery-device-usb-ids.patch) | both | `bootable/recovery` |
| [`settings-connectivity-check-switch`](features/base/settings-connectivity-check-switch.patch) | both | `packages/apps/Settings` |
| [`settings-refresh-rate-ui-1-port-from-18.1`](features/lineage/settings-refresh-rate-ui-1-port-from-18.1.patch) | LineageOS | `packages/apps/Settings` |
| [`settings-refresh-rate-ui-2-fixes`](features/lineage/settings-refresh-rate-ui-2-fixes.patch) | LineageOS | `packages/apps/Settings` |
| [`settings-slider-for-animation-scales`](features/lineage/settings-slider-for-animation-scales.patch) | LineageOS | `packages/apps/Settings` |
| [`settings-usb-mass-storage-option`](features/base/settings-usb-mass-storage-option.patch) | both | `packages/apps/Settings` |
| [`show-adb-root-option`](features/base/show-adb-root-option.patch) | both | `packages/apps/Settings` |
| [`show-bars-in-fullscreen-apps-framework`](features/base/show-bars-in-fullscreen-apps-framework.patch) | both | `frameworks/base` |
| [`show-bars-in-fullscreen-apps-native`](features/base/show-bars-in-fullscreen-apps-native.patch) | both | `frameworks/native` |
| [`show-bars-in-fullscreen-apps-permissioncontroller`](features/base/show-bars-in-fullscreen-apps-permissioncontroller.patch) | both | `packages/apps/PermissionController` |
| [`show-bars-in-fullscreen-apps-settings`](features/base/show-bars-in-fullscreen-apps-settings.patch) | both | `packages/apps/Settings` |
| [`slim-recents-split-screen`](features/rr/slim-recents-split-screen.patch) | RR-Q | `frameworks/opt/slimrecent` |
| [`surfaceflinger-show-refresh-rate-query`](features/lineage/surfaceflinger-show-refresh-rate-query.patch) | LineageOS | `frameworks/native` |
| [`systemui-legacy-recents-builtin`](features/base/systemui-legacy-recents-builtin.patch) | both | `frameworks/base` |
| [`vpn-allow-local-network-access-netd`](features/base/vpn-allow-local-network-access-netd.patch) | both | `system/netd` |
| [`vpn-allow-local-network-access-settings`](features/base/vpn-allow-local-network-access-settings.patch) | both | `packages/apps/Settings` |

## Look: `look/`

Only changes how things look: styles, icons, colours, fonts and sizes.

| Patch | ROM | Repo |
|---|---|---|
| [`audiofx-android-4x-switches`](look/rr/audiofx-android-4x-switches.patch) | RR-Q | `packages/apps/AudioFX` |
| [`bar-colors-framework`](look/rr/bar-colors-framework.patch) | RR-Q | `frameworks/base` |
| [`bar-colors-settings`](look/rr/bar-colors-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`bluetooth-icon-when-on`](look/base/bluetooth-icon-when-on.patch) | both | `frameworks/base` |
| [`fm2-dark-mode`](look/base/fm2-dark-mode.patch) | both | `vendor/qcom/opensource/fm-commonsys` |
| [`recovery-lineage16-style-menus`](look/base/recovery-lineage16-style-menus.patch) | both | `bootable/recovery` |
| [`settings-color-picker-lineage-presets`](look/rr/settings-color-picker-lineage-presets.patch) | RR-Q | `packages/apps/Settings` |
| [`settings-landscape-preview`](look/rr/settings-landscape-preview.patch) | RR-Q | `packages/apps/Settings` |
| [`settings-lineage-search-bar-results`](look/rr/settings-lineage-search-bar-results.patch) | RR-Q | `packages/apps/SettingsIntelligence` |
| [`settings-lineage-search-bar`](look/rr/settings-lineage-search-bar.patch) | RR-Q | `packages/apps/Settings` |
| [`settings-seekbar-buttons`](look/rr/settings-seekbar-buttons.patch) | RR-Q | `packages/apps/Settings` |
| [`settings-stock-size-unlock-pattern`](look/base/settings-stock-size-unlock-pattern.patch) | both | `packages/apps/Settings` |
| [`settings-volte-vowifi-icon-preview`](look/rr/settings-volte-vowifi-icon-preview.patch) | RR-Q | `packages/apps/Settings` |
| [`setupdesign-fillcontentlayout-max-size-setter`](look/base/setupdesign-fillcontentlayout-max-size-setter.patch) | both | `external/setupdesign` |
| [`statusbar-battery-charging-color-framework`](look/rr/statusbar-battery-charging-color-framework.patch) | RR-Q | `frameworks/base` |
| [`statusbar-battery-charging-color-settings`](look/rr/statusbar-battery-charging-color-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`statusbar-battery-text-spacing`](look/rr/statusbar-battery-text-spacing.patch) | RR-Q | `frameworks/base` |
| [`statusbar-edge-padding-framework`](look/rr/statusbar-edge-padding-framework.patch) | RR-Q | `frameworks/base` |
| [`statusbar-scale-contents-framework`](look/rr/statusbar-scale-contents-framework.patch) | RR-Q | `frameworks/base` |
| [`statusbar-scale-contents-overlays`](look/rr/statusbar-scale-contents-overlays.patch) | RR-Q | `packages/overlays/Resurrection` |
| [`statusbar-scale-contents-settings`](look/rr/statusbar-scale-contents-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`statusbar-scale-contents-vendor`](look/rr/statusbar-scale-contents-vendor.patch) | RR-Q | `vendor/rr` |
| [`styles-android-4x-framework`](look/rr/styles-android-4x-framework.patch) | RR-Q | `frameworks/base` |
| [`styles-android-4x-overlays`](look/rr/styles-android-4x-overlays.patch) | RR-Q | `packages/overlays/Resurrection` |
| [`styles-android-4x-settings`](look/rr/styles-android-4x-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`styles-android-4x-vendor`](look/rr/styles-android-4x-vendor.patch) | RR-Q | `vendor/rr` |
| [`systemui-stock-size-unlock-pattern`](look/base/systemui-stock-size-unlock-pattern.patch) | both | `frameworks/base` |
| [`text-style-everywhere-framework`](look/rr/text-style-everywhere-framework.patch) | RR-Q | `frameworks/base` |
| [`text-style-everywhere-settings`](look/rr/text-style-everywhere-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`ui-polish-fonts-date-framework`](look/rr/ui-polish-fonts-date-framework.patch) | RR-Q | `frameworks/base` |
| [`ui-polish-fonts-date-settings`](look/rr/ui-polish-fonts-date-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`ui-polish-holo-framework`](look/rr/ui-polish-holo-framework.patch) | RR-Q | `frameworks/base` |
| [`ui-polish-holo-lineageparts`](look/rr/ui-polish-holo-lineageparts.patch) | RR-Q | `packages/apps/LineageParts` |
| [`ui-polish-holo-overlays`](look/rr/ui-polish-holo-overlays.patch) | RR-Q | `packages/overlays/Resurrection` |
| [`ui-polish-holo-settings`](look/rr/ui-polish-holo-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`ui-polish-icon-tiles-framework`](look/rr/ui-polish-icon-tiles-framework.patch) | RR-Q | `frameworks/base` |
| [`ui-polish-icon-tiles-settings`](look/rr/ui-polish-icon-tiles-settings.patch) | RR-Q | `packages/apps/Settings` |
| [`ui-polish-signal-icons-framework`](look/rr/ui-polish-signal-icons-framework.patch) | RR-Q | `frameworks/base` |
| [`ui-polish-signal-icons-overlays`](look/rr/ui-polish-signal-icons-overlays.patch) | RR-Q | `packages/overlays/Resurrection` |
| [`ui-polish-unknown-sources-icon`](look/rr/ui-polish-unknown-sources-icon.patch) | RR-Q | `packages/apps/Settings` |
| [`ui-radius-rectangle-overlays`](look/rr/ui-radius-rectangle-overlays.patch) | RR-Q | `packages/overlays/Resurrection` |

## Sony phones: `sony/`

Workarounds for Sony's own hardware, files and modem setup. They are safe to have in builds for other phones.
Fixes for Qualcomm code that any phone with the same chip can use are in the other folders.

| Patch | ROM | Repo |
|---|---|---|
| [`edo-resend-screen-brightness-at-boot`](sony/base/edo-resend-screen-brightness-at-boot.patch) | both | `frameworks/base` |
| [`livedisplay-sdm-factory-calibration`](sony/base/livedisplay-sdm-factory-calibration.patch) | both | `hardware/lineage/livedisplay` |
| [`nfc-nxp-config-file-by-property`](sony/base/nfc-nxp-config-file-by-property.patch) | both | `hardware/nxp/nfc` |
| [`nfc-sleep-cards-for-cxd224x`](sony/base/nfc-sleep-cards-for-cxd224x.patch) | both | `packages/apps/Nfc` |
| [`sdm845-display-signal-default-mode`](sony/base/sdm845-display-signal-default-mode.patch) | both | `hardware/qcom-caf/sdm845/display` |
| [`sony-modemconfig-fall-back-to-generic-ims`](sony/base/sony-modemconfig-fall-back-to-generic-ims.patch) | both | `hardware/sony/SonyOpenTelephony` |
| [`sony-modemconfig-no-notification`](sony/base/sony-modemconfig-no-notification.patch) | both | `hardware/sony/SonyOpenTelephony` |
| [`telephony-sony-sim-detect`](sony/base/telephony-sony-sim-detect.patch) | both | `frameworks/opt/telephony` |
| [`telephony-sony-somchook-apn-profile`](sony/base/telephony-sony-somchook-apn-profile.patch) | both | `frameworks/opt/telephony` |

## Building: `build/`

Compile fixes, build tools, and what is left out of the ROM.

| Patch | ROM | Repo |
|---|---|---|
| [`add-missing-nothrow`](build/base/add-missing-nothrow.patch) | both | `bionic` |
| [`fix-class-templates`](build/base/fix-class-templates.patch) | both | `libnativehelper` |
| [`fix-custom-apn-script`](build/lineage/fix-custom-apn-script.patch) | LineageOS | `vendor/lineage` |
| [`fix-custom-apn-script`](build/rr/fix-custom-apn-script.patch) | RR-Q | `vendor/rr` |
| [`fix-fallthrough-in-keymaster`](build/base/fix-fallthrough-in-keymaster.patch) | both | `system/keymaster` |
| [`fix-llvm-unwind-findUnwindSections`](build/base/fix-llvm-unwind-findUnwindSections.patch) | both | `external/libunwind_llvm` |
| [`fix-native-vulkan`](build/base/fix-native-vulkan.patch) | both | `frameworks/native` |
| [`fix-netd-bpf-tcp-flag-size`](build/base/fix-netd-bpf-tcp-flag-size.patch) | both | `system/netd` |
| [`fix-RVO-in-bandwidthcontroller`](build/base/fix-RVO-in-bandwidthcontroller.patch) | both | `system/netd` |
| [`fix-self-assign-in-libnetdbpf`](build/base/fix-self-assign-in-libnetdbpf.patch) | both | `system/netd` |
| [`fix-setLocked-signature`](build/base/fix-setLocked-signature.patch) | both | `system/libhidl` |
| [`fix-veritykeyid-with-openssl3`](build/base/fix-veritykeyid-with-openssl3.patch) | both | `build/make` |
| [`fix_audit2allow`](build/base/fix_audit2allow.patch) | both | `external/selinux` |
| [`full-username-in-build-number`](build/base/full-username-in-build-number.patch) | both | `build/make` |
| [`make-hidl_enum_values-inline`](build/base/make-hidl_enum_values-inline.patch) | both | `system/tools/hidl` |
| [`make-stub-symbols-visible`](build/base/make-stub-symbols-visible.patch) | both | `build/soong` |
| [`remove-updater`](build/lineage/remove-updater.patch) | LineageOS | `vendor/lineage` |
| [`remove-updater`](build/rr/remove-updater.patch) | RR-Q | `vendor/rr` |
| [`remove_log_check`](build/base/remove_log_check.patch) | both | `system/core` |
| [`sdm845-display-fix-newer-clang-compile-error`](build/base/sdm845-display-fix-newer-clang-compile-error.patch) | both | `hardware/qcom-caf/sdm845/display` |
| [`services-drop-provider-only-services`](build/base/services-drop-provider-only-services.patch) | both | `frameworks/base` |
| [`sm8250-display-fix-newer-clang-compile-error`](build/base/sm8250-display-fix-newer-clang-compile-error.patch) | both | `hardware/qcom-caf/sm8250/display` |
| [`sound-picker-remove-google`](build/rr/sound-picker-remove-google.patch) | RR-Q | `vendor/rr` |
| [`update-cpp-define-generator`](build/base/update-cpp-define-generator.patch) | both | `art` |
| [`use-uxtw-instead-of-lsl-for-asm`](build/base/use-uxtw-instead-of-lsl-for-asm.patch) | both | `art` |

## LineageOS patches RR Q doesn't need

Every patch in a `lineage/` folder that has no version in `rr/` is listed here, so nothing gets missed when a patch
is added to only one of the ROMs.

| Patch in a `lineage/` folder | Why it isn't in `rr/` |
|---|---|
| `advanced-restart-on-lockscreen-*` | RR's own power menu already shows these options when locked |
| `assist-key-double-tap-*` | RR has its own double tap for the assistant key |
| `fix_charge_sound_uri` | RR already has this fix |
| `hardening-browser-no-default-location`, `hardening-supl-no-imsi` | RR already does this |
| `microg-classic-signature-spoofing` | RR has signature spoofing built in; `microg-fake-signinginfo` adds the newer part |
| `navbar-arrow-keys-keep-order` | RR's arrow keys have fixed left and right positions |
| `secure-nfc-per-user-*` | RR already has this |
| `security-fixes-binder-parcel`, `security-fixes-framework-from-rr`, `security-fixes-nfc-app`, `security-fixes-telephony-service` | RR already has these fixes |
| `settings-refresh-rate-ui-*`, `surfaceflinger-show-refresh-rate-query` | RR has its own refresh rate setting, which writes the same values at startup |
| `settings-slider-for-animation-scales` | taken from RR; `settings-keep-animation-scales` has the other half |

## Credits

From Alexander Grund's (Flamefire) [android_device_sony_lilac `patches/`](https://github.com/Flamefire/android_device_sony_lilac/tree/lineage-17.1/patches), in some cases
updated or adapted since:

- for both ROMs: add-missing-nothrow, add-network-stack-permission, allow-whitelisting-of-default-apps, dont-assume-default-apps-are-whitelisted, fix_audit2allow, fix-class-templates, fix-fallthrough-in-keymaster, fix-llvm-unwind-findUnwindSections, fix-messaging-doze, fix-native-vulkan, fix-RVO-in-bandwidthcontroller, fix-self-assign-in-libnetdbpf, fix-setLocked-signature, make-hidl_enum_values-inline, make-stub-symbols-visible, remove_log_check, show-adb-root-option, update-cpp-define-generator, use-uxtw-instead-of-lsl-for-asm, workaround_egl_lib_symbols
- only for one ROM: fix_charge_sound_uri (17.1), fix-custom-apn-script, remove-updater
- `security/rr-asb/`: all of them, from his `asb-2023-12` .. `asb-2025-05` folders (three re-anchored for RR-Q)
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
