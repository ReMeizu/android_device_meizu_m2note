# Meizu M2 Note (m2note)

Device tree for the Meizu M2 Note for LineageOS 20.0.

## Specifications

| | |
|---|---|
| Codename | m2note (M571) |
| SoC | MediaTek MT6753 |
| CPU | ARM Cortex-A53 |
| GPU | Mali-T720 MP3 |
| Display | 1080x1920 |
| Kernel | Prebuilt Linux 3.18 (`Image.gz-dtb`) |

## Status

- A complete ROM built from this branch has not been tested on the device.
- Boot, display, touch, audio, Bluetooth, sensors: untested.
- Wi-Fi: vendor HAL integration incomplete, untested.
- Mobile network: untested; proprietary modem firmware required.
- Camera: legacy vendor HAL, untested.
- GPS: disabled.
- SELinux: permissive.
- The system image is trimmed (bundled apps, CJK fonts) to fit the stock
  1536 MiB system partition; no repartitioning needed. See
  [the trim list](fit1536/m2note-fit1536-trim.txt).

## Building

Project members can use [meizu_m2note.xml](https://github.com/ReMeizu/android_local_manifests_meizu/blob/lineage-20.0/meizu_m2note.xml).
It includes private repositories, so for a public checkout place this branch at
`device/meizu/m2note` in a LineageOS 20.0 tree and supply the dependencies below.

Required external inputs:

- The vendor tree at `vendor/meizu/m2note`.
- A prebuilt kernel at `prebuilt-kernel/Image.gz-dtb` matching
  [EXPECTED.txt](prebuilt-kernel/EXPECTED.txt); the build refuses a missing or
  different image.
- Device config files referenced by `device.mk` but not included here, such as
  `configs/agps_profiles_conf2.xml` and `configs/audio/audio_device.xml`.

Related device, common and kernel trees are listed in the
[source index](https://github.com/ReMeizu).

After adding the required inputs, build from the Android source root.

```sh
source build/envsetup.sh
breakfast m2note
brunch m2note
```
