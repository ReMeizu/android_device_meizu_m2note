LOCAL_PATH := $(call my-dir)

# Blob ABI shims, paired with their users in BoardConfig.mk.

# __pthread_gettid, removed from bionic in Android 9; used by the video codec blobs.
include $(CLEAR_VARS)
LOCAL_MODULE        := libshim_vcodec_m2note
LOCAL_MODULE_TAGS   := optional
LOCAL_PROPRIETARY_MODULE := true
LOCAL_SRC_FILES     := pthread_gettid_shim.c
LOCAL_MULTILIB      := both
LOCAL_SHARED_LIBRARIES := libc
include $(BUILD_SHARED_LIBRARY)

# ICU *_53 symbol forwarders for mtk_agpsd, libdrmmtkutil, libmzplayer and
# libtaglib; Android 9 ships ICU 60.
include $(CLEAR_VARS)
LOCAL_MODULE := libshim_icu53_m2note
LOCAL_SRC_FILES := icu53.cpp
LOCAL_SHARED_LIBRARIES := libicuuc
LOCAL_C_INCLUDES := external/icu/icu4c/source/common
LOCAL_MULTILIB := both
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_TAGS := optional
include $(BUILD_SHARED_LIBRARY)
