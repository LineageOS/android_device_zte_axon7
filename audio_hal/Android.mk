#
# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(call my-dir),$(call project-path-for,qcom-audio))

DEVICE_AUDIO_DIR := $(call my-dir)
QCOM_CAF_AUDIO_DIR := hardware/qcom-caf/msm8996/audio

HAL_GEN := $(TARGET_OUT_INTERMEDIATES)/SHARED_LIBRARIES/audio.primary.$(TARGET_BOARD_PLATFORM)_intermediates/patched

# LOCAL_CFLAGS as per build/soong/cc/config/global.go
$(shell \
    mkdir -p $(HAL_GEN) && \
    cp -ru $(QCOM_CAF_AUDIO_DIR)/hal/* $(HAL_GEN)/ && \
    sed -i 's|$$(call my-dir)|$(HAL_GEN)|g; s|-Wall -Werror|-Wall -Wno-error|g' $(HAL_GEN)/Android.mk && \
    sed -i 's|^const char \* const use_case_table|extern const char * const use_case_table|' $(HAL_GEN)/audio_hw.h && \
    patch -d $(HAL_GEN) -N -p2 < $(DEVICE_AUDIO_DIR)/axon7-hifi-direct-pcm.patch >/dev/null 2>&1 || true \
)

include $(HAL_GEN)/Android.mk
include $(QCOM_CAF_AUDIO_DIR)/voice_processing/Android.mk
include $(QCOM_CAF_AUDIO_DIR)/visualizer/Android.mk
include $(QCOM_CAF_AUDIO_DIR)/post_proc/Android.mk

endif
