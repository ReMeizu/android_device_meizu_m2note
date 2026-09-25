LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),m2note)
include $(call all-makefiles-under,$(LOCAL_PATH))
# vendor/mediatek already builds its modules for m2note; do not include them
# here again or they get defined twice. The common Meizu tree skips m2note,
# hence the local libbt-vendor.
endif
