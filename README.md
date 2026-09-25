# Meizu M2 Note (m2note)

Device tree for the Meizu M2 Note for LineageOS 16.0.

## Specifications

| | |
|---|---|
| Codename | m2note (M571) |
| SoC | MediaTek MT6753 |
| CPU | 8x ARM Cortex-A53 |
| GPU | Mali-T720 MP3 |
| Display | 1080x1920, 420 dpi |
| Kernel | Linux 3.18.19 (`m2note_defconfig`), prebuilt with appended DTB |

## Status

- A full userdebug ROM builds; boot and components are untested on hardware.
- Display: source-built HWC 1.1 (`hwcomposer/`), untested.
- Wi-Fi, Bluetooth, audio, sensors, GPS: untested.
- Mobile network: untested; proprietary modem firmware required.
- Camera: legacy vendor HAL, untested.
- SELinux: permissive.

## Building

Sync LineageOS 16.0, place this tree at `device/meizu/m2note`, then:

```sh
source build/envsetup.sh
breakfast m2note
brunch m2note
```

Required external inputs:

- The vendor tree at `vendor/meizu/m2note` and `vendor/mediatek`.
- A prebuilt kernel at `prebuilt-kernel/Image-native-318.gz-dtb` matching
  [EXPECTED.txt](prebuilt-kernel/EXPECTED.txt); the build refuses a missing or
  different image. [check_appended_dtb.sh](tools/check_appended_dtb.sh)
  verifies the appended DTB.
- Device files referenced by the makefiles but not included here, such as
  `keylayout/ACCDET.kl` and `keylayout/AVRCP.kl`.

Related device, common and kernel trees are listed in the
[source index](https://github.com/nomorecoolnicknames/remeizu/blob/main/SOURCE_INDEX.md).
