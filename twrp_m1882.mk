#
# Copyright (C) 2026 OrangeFox Recovery Project
#

# Inherit from common 64-bit product configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit TWRP / OrangeFox common configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/meizu/m1882/device.mk)

PRODUCT_DEVICE := m1882
PRODUCT_NAME := twrp_m1882
PRODUCT_BRAND := Meizu
PRODUCT_MODEL := 16th
PRODUCT_MANUFACTURER := Meizu

PRODUCT_GMS_CLIENTID_BASE := android-meizu
