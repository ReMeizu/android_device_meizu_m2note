# This branch targets Android 9 only.
ifneq ($(PLATFORM_SDK_VERSION),28)
$(error lineage_m2note requires LineageOS 16.0 / Android SDK 28)
endif

# Inherit from those products
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product, device/meizu/m2note/device.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += device/meizu/m2note/overlay

# Device identifier
PRODUCT_NAME := lineage_m2note
PRODUCT_DEVICE := m2note
PRODUCT_BRAND := meizu
PRODUCT_MANUFACTURER := Meizu
PRODUCT_MODEL := M2 Note
PRODUCT_RELEASE_NAME := m2note
TARGET_OTA_ASSERT_DEVICE := m2note,m571,M571H
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=lineage_m2note \
    PRODUCT_DEVICE=m2note \
    TARGET_DEVICE=m2note

LINEAGE_BUILD := m2note

# The vendor blobs come from Android 6.0 (API 23); no full Treble.
PRODUCT_SHIPPING_API_LEVEL := 23
PRODUCT_FULL_TREBLE_OVERRIDE := false

# Work around profman crashing with SIGBUS while building the boot image.
PRODUCT_USE_PROFILE_FOR_BOOT_IMAGE := false

PRODUCT_GMS_CLIENTID_BASE := android-meizu

# Insecure ADB for development builds
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.secure=0 \
    ro.debuggable=1 \
    ro.adb.secure=0 \
    persist.sys.usb.config=adb \
    persist.service.adb.enable=1
