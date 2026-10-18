#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# grizzly (Pixel 11 Pro); the shared family config is in device/google/malibu.

# Prebuilt; the Image is the family build, vendor_dlkm and dtbo are grizzly's own.
TARGET_LINUX_KERNEL_VERSION := 6.12
TARGET_KERNEL_DEVICE := grizzly
TARGET_KERNEL_DIR := device/google/$(TARGET_KERNEL_DEVICE)-kernels/$(TARGET_LINUX_KERNEL_VERSION)

# Recovered from the stock overlays the blob list drops; priorities are stock's own,
# vendor 0 and product 1.
PRODUCT_PACKAGES += \
    FrameworkResOverlayVendorGrizzly \
    FrameworkResOverlayProductGrizzly \
    SystemUIGoogleOverlayVendorGrizzly \
    SystemUIGoogleOverlayProductGrizzly \
    SettingsGoogleOverlayVendorGrizzly \
    SettingsGoogleOverlayProductGrizzly \
    TeleServiceOverlayVendorGrizzly \
    TeleServiceOverlayProductGrizzly \
    SettingsProviderOverlayVendorGrizzly \
    SettingsProviderOverlayProductGrizzly \
    FrameworkResOverlayLineageGrizzly \
    LineageSdkOverlayGrizzly \
    SettingsOverlayLineageGrizzly \
    PixelDisplayServiceOverlayProductGrizzly \
    PixelSystemServiceOverlayProductGrizzly

# config_face_enroll points Settings here; the HAL draws the preview itself.
PRODUCT_PACKAGES += \
    FaceEnroll

PRODUCT_PRODUCT_PROPERTIES += \
    persist.vendor.audio.sw_offload=true \
    persist.bluetooth.sw_offload=true \
    bluetooth.device_id.product_id=16667 \
    bluetooth.profile.tmap.broadcast_media_receiver.enabled=true \
    ro.build.device_family=PKK4CGY44CS49YI4 \
    ro.alch3my.maintainer=Pyrtle93 \
    ro.alch3my.maintainer.url=https://t.me/PyrtlesPixels

# Alch3myOS About phone
PRODUCT_PACKAGES += \
    Alch3mySettingsGrizzly

# The three vendor.*.modules/devices.ready properties gate the init blocks incl. the
# vibrator HAL; without them system_server waits on IVibratorManager forever.
PRODUCT_COPY_FILES += \
    device/google/grizzly/init.insmod.grizzly.cfg:$(TARGET_COPY_OUT_VENDOR_DLKM)/etc/init.insmod.grizzly.cfg

# The qfp extension interface only the fingerprint daemon registers.
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/vintf/qfp_framework_matrix_system_ext.xml

# Vendor properties recovered from stock. Without ro.hardware.egl there is no display.
include device/google/grizzly/vendor_props.mk

# Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayGrizzly

# Device-specific IMS & Framework RROs
PRODUCT_PACKAGES += \
    TeleServiceOverlayGrizzly

# grizzly-specific system_ext configs
PRODUCT_COPY_FILES += \
    device/google/grizzly/configs/permissions/privapp-permissions-grizzly-scone.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-grizzly-scone.xml \
    device/google/grizzly/configs/sysconfig/grizzly-scone.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/sysconfig/grizzly-scone.xml

# Inherit prebuilt stock vendor_ramdisk USB PHY firmware & recovery HALs
$(call inherit-product-if-exists, vendor/google/grizzly-images/grizzly-images.mk)

# First-stage fstab & recovery init from vendor/google/grizzly-images
PRODUCT_COPY_FILES += \
    vendor/google/grizzly-images/proprietary/fstab.malibu:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/system/etc/fstab.malibu \
    vendor/google/grizzly-images/proprietary/init.recovery.malibu.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.malibu.rc
