#
# Copyright (C) 2022-2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from marble device
$(call inherit-product, device/xiaomi/marble/device.mk)

TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2400

AVIUM_MAINTAINER := AviderMin
AVIUM_IS_OFFICIAL := false
AVIUM_SETTINGS_SOC_MODEL_NAME := Snapdragon® 7+ Gen 2
AVIUM_SETTINGS_DEVICE_CODENAME := marble

$(call inherit-product, vendor/avium/config/common_full_phone.mk)

PRODUCT_NAME := avium_marble
PRODUCT_SYSTEM_NAME := marble
PRODUCT_DEVICE := marble
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 23049RAD8C

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="marble-user 15 AQ3A.250226.002 OS3.0.5.0.VMRCNXM release-keys" \
    BuildFingerprint=Redmi/marble/marble:15/AQ3A.250226.002/OS3.0.5.0.VMRCNXM:user/release-keys \
    DeviceProduct=marble \
    SystemName=marble

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
