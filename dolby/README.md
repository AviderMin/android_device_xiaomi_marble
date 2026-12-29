# Dolby Atmos for marble

Controller source: [xiaomi-sm8450-marble/android_hardware_dolby](https://github.com/xiaomi-sm8450-marble/android_hardware_dolby/tree/115df015fcf68ec8bcd8ebaa8ab4e40957f46024/dolby).
The dolby/ subtree was split at that revision with git subtree split and merged without squashing.
The controller uses the DAP AudioEffect UUID on session 0. No upstream binary bundle is used.

Stock source: marble_images_OS3.0.5.0.VMRCNXM_15.0.zip.
DAX version: DAX3_3.6.1.6_r1. See the Dolby section of proprietary-files.txt for the pinned files.
The vendor init script creates /data/vendor/dolby. The stock VINTF fragment declares IDms/default.
The audio HAL loads 64-bit libhwdap via sku_ukee/audio_effects.xml.
This integration covers audio effects only. Do not enable the legacy DS2 path.

After flashing, check the service, then play media while switching profiles in Settings or the QS tile.
Verify speaker, wired/USB and Bluetooth playback, reboot persistence and absence of new SELinux denials.

```sh
adb shell getprop init.svc.dms-hal-2-0
adb shell lshal | grep vendor.dolby.hardware.dms
adb shell dumpsys media.audio_flinger | grep -iE '9d4921da|dolby|dap'
adb shell pm path org.lunaris.dolby
```
