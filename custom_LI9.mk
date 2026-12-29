#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/tecno/LI9/device.mk)

# Force ADB to start without host authentication for debugging
WITH_ADB_INSECURE := true

# Use LI9's native SenseTime Face Unlock HAL instead of ParanoidSense
TARGET_PROVIDES_FACE_UNLOCK_HAL := true

# Inherit some common PixelOS stuff.
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := custom_LI9
PRODUCT_DEVICE := LI9
PRODUCT_MANUFACTURER := TECNO
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := LI9

# Build info
PRODUCT_GMS_CLIENTID_BASE := android-transsion

LI9_BUILD_TAG := $(if $(wildcard vendor/lineage-priv/keys/keys.mk),release-keys,test-keys)

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sys_tssi_64_armv82_tecno_dolby_ota_1_ab-user 15 AP3A.240905.015.A2 979471 release-keys" \
    BuildFingerprint=TECNO/TSSI/FULL-64-ARMV82:15/AP3A.240905.015.A2/260113V1142:user/$(LI9_BUILD_TAG) \
    SystemModel=$(PRODUCT_SYSTEM_DEVICE) \
    SystemName=$(PRODUCT_SYSTEM_NAME) \
    ProductModel=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)
