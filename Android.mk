#
# Copyright (C) 2026 OrangeFox Recovery Project
# Device: Meizu 16th (m1882) - Retrofit Dynamic Partitions (Android 15 compatible)
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),m1882)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
