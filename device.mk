#
# Copyright (C) 2026 OrangeFox Recovery Project
#

LOCAL_PATH := device/meizu/m1882

# Retrofit Dynamic Partitions (required for LineageOS 22.2 / Android 15)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_RETROFIT_DYNAMIC_PARTITIONS := true

# API level (matches LineageOS 22.2 prop.default)
PRODUCT_SHIPPING_API_LEVEL := 26

# Fastbootd, logical partition tools & Qualcomm FBE decryption (keymaster@3.0)
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.0-impl-mock \
    fastbootd \
    lptools \
    lpunpack \
    lpmake \
    lpdump \
    qcom_decrypt \
    qcom_decrypt_fbe

# Ensure recovery init scripts and fstab are included
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.qcom.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.qcom.rc \
    $(LOCAL_PATH)/recovery/root/system/etc/init/init.qcom.recovery.rc:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/init/init.qcom.recovery.rc \
    $(LOCAL_PATH)/recovery/root/system/etc/twrp.flags:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.flags

# Dynamic partition super metadata config
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)
