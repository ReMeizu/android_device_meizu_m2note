# libbt-vendor from device/meizu/m3_meizu_m6-common (Apache-2.0); the common
# makefile skips m2note. It dlopens libbluetoothdrv.so, which the stock blobs
# ship for both ABIs, so the 64-bit AOSP bluetooth@1.0 service can load it.
ifeq ($(TARGET_DEVICE),m2note)
ifneq ($(BOARD_HAVE_BLUETOOTH_MTK),)

LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)

LOCAL_C_INCLUDES := system/bt/hci/include
LOCAL_CFLAGS := -g -c -W -Wall -O2 -D_POSIX_SOURCE
LOCAL_SRC_FILES := libbt-vendor-mtk.c
LOCAL_SHARED_LIBRARIES := libcutils libutils liblog libdl
LOCAL_MODULE := libbt-vendor
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MULTILIB := both

include $(BUILD_SHARED_LIBRARY)

endif
endif
