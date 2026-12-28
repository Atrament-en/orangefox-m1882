#!/usr/bin/env bash
#
# OrangeFox 12.1 Build Variables for Meizu 16th (m1882)
# Retrofit Dynamic Partitions (LineageOS 22.2 / Android 15 compatible)
#

FDEVICE="m1882"

fox_get_target_device() {
    local chkdev
    chkdev=$(echo "${BASH_SOURCE:-}" | grep -w "$FDEVICE" || true)
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE" || true)
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
    true
}

if [ -z "${1:-}" ] && [ -z "${FOX_BUILD_DEVICE:-}" ]; then
    fox_get_target_device
fi

if [ "${1:-}" = "$FDEVICE" ] || [ "${FOX_BUILD_DEVICE:-}" = "$FDEVICE" ]; then
    # Target / Build metadata
    export FOX_TARGET_DEVICES="m1882"
    export TARGET_DEVICE_ALT="m1882,meizu_16th,16th"
    export FOX_BUILD_TYPE="Unofficial"
    export FOX_VERSION="R12.1_m1882_A15"
    export FOX_VARIANT="default"
    export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1

    # Display (Meizu 16th: 1080x2160 AMOLED, no notch)
    export OF_SCREEN_H=2160
    export OF_STATUS_H=60
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_HIDE_NOTCH=1
    export OF_ALLOW_DISABLE_NAVBAR=0
    export OF_FLASHLIGHT_ENABLE=0

    # Dynamic Partitions (5 GiB retrofit super: system + vendor + custom)
    export OF_ENABLE_LPTOOLS=1
    export OF_DYNAMIC_FULL_SIZE=5368709120

    # Tools & Utilities
    export OF_USE_MAGISKBOOT=1
    export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
    export OF_USE_GREEN_LED=0
    export OF_USE_NEW_MAGISKBOOT=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_NANO_EDITOR=1
    export FOX_USE_LZMA_COMPRESSION=1
    export FOX_DELETE_AROMAFM=1
    export FOX_REPLACE_TOOLBOX_GETPROP=1

    # Compatibility
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_NO_MIUI_PATCH_WARNING=1
    export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
    export OF_QUICK_BACKUP_LIST="/boot;/dtbo;/persist;"
    export OF_CHECK_OVERWRITE_ATTEMPTS=1
    export OF_MAINTAINER="m1882-community"

    # Do NOT force-disable dm-verity/encryption automatically
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=0
    export OF_KEEP_DM_VERITY=1
fi
