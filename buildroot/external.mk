BR2_EXTERNAL_NANOPI_PATH := $(call qstrip,$(BR2_EXTERNAL_NANOPI_PATH))
include $(sort $(wildcard $(BR2_EXTERNAL_NANOPI_PATH)/package/*/*.mk))
