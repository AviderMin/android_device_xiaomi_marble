Copyright (C) 2023-2024 The LineageOS Project

Device configuration for POCO F5 / Xiaomi Redmi Note 12 Turbo
=============================================================

The POCO F5 / Xiaomi Redmi Note 12 Turbo (codenamed _"marble"_) is an upper mid-range smartphone from Xiaomi.

It was released in China in March 2023 and globally in May 2023.

## Device specifications

Basic   | Spec Sheet
-------:|:-------------------------
Platform | Snapdragon® 7+ Gen 2 (SM7475)
RAM & Storage | 8GB/256GB, 12GB/256GB, 12GB/512GB, 16GB/1024GB (LPDDR5 RAM, UFS 3.1 storage)
Shipped Android Version | 13
Battery | Non-removable, 5000 mAh
Display | 6.67″, 120Hz, 2400x1080 (395 ppi)
Rear camera | 64MP wide angle, 8MP ultra wide-angle, 2MP macro
Front camera | 16MP in-display

## Device picture

![POCO F5](https://i02.appmifile.com/173_operator_sg/20/04/2023/27b9038f6166371bea81e9b5aad9a66a.png "POCO F5 in black, white and blue")

## AviumUI 17.2

Use product `avium_marble`. This checkout includes the LineageOS lineage-24.0
marble and SM8450 platform configurations. The matching AviderMin vendor
repository includes both sets of proprietary files. No separate Xiaomi
common device or vendor checkout is required.

| Path | Source | Branch |
| --- | --- | --- |
| device/xiaomi/marble | AviderMin/android_device_xiaomi_marble | avium-17.2 |
| vendor/xiaomi/marble | AviderMin/proprietary_vendor_xiaomi_marble | avium-17.2 |
| hardware/xiaomi | LineageOS/android_hardware_xiaomi | lineage-24.0 |

The device uses the complete Marble-6.6.165-AOSP-Rootless-4K kernel set
under `prebuilt/kernel` (archive SHA-256
`71cab2cac3d5d81432c5d9af027da2ed1ca4782cf59e509de6a579f37288e487`).
Verify it with `cd prebuilt/kernel && sha256sum -c SHA256SUMS`.
The 86 first-stage modules are byte-identical to their vendor_dlkm copies.
Recovery shares the full driver set. Android regenerates module indexes
for each mount point. Keep the kernel, DTB, DTBO and modules together.
See the included kernel README for provenance and testing requirements.

The CN hardware
variant loads properties/build_CN.prop for Redmi Note 12 Turbo. The base
product uses the China OS3.0.5.0.VMRCNXM fingerprint. The OTA does
not ship radio or bootloader partition images. The device must already
have compatible firmware installed. Unpinned proprietary files come from
marble OS3.0.5.0.VMRCNXM. Keep the upstream pinned files available when
running extract-files.py.

Initial port. Full ROM compilation and hardware testing are pending.
