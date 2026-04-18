#
# Copyright (C) 2020 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

BOARD_FLASH_BLOCK_SIZE                 := 4096
BOARD_BOOTIMAGE_PARTITION_SIZE         := 83886080
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE   := 83886080
BOARD_RECOVERYIMAGE_PARTITION_SIZE     := 66060288
BOARD_USERDATAIMAGE_PARTITION_SIZE     := 10099646976
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE  := 83886080
BOARD_USES_METADATA_PARTITION          := true
TARGET_USERIMAGES_USE_EXT4             := true
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE        := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE    := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE     := ext4
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_ODM                    := odm
TARGET_COPY_OUT_PRODUCT                := product
TARGET_COPY_OUT_SYSTEM_DLKM            := system_dlkm
TARGET_COPY_OUT_SYSTEM_EXT             := system_ext
TARGET_COPY_OUT_VENDOR                 := vendor
TARGET_COPY_OUT_VENDOR_DLKM            := vendor_dlkm

BOARD_NVIDIA_DYNAMIC_PARTITIONS_PARTITION_LIST := product system system_dlkm system_ext vendor vendor_dlkm odm
BOARD_NVIDIA_DYNAMIC_PARTITIONS_SIZE           := 5268184832
BOARD_SUPER_PARTITION_GROUPS                   := nvidia_dynamic_partitions
BOARD_SUPER_PARTITION_SIZE                     := 10737418240

# Android Verified Boot
BOARD_AVB_ENABLE ?= true
ifeq ($(BOARD_AVB_ENABLE),true)
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS                += --flags 3
BOARD_AVB_ALGORITHM                             ?= SHA256_RSA4096
BOARD_AVB_KEY_PATH                              ?= external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_BOOT_ALGORITHM                        := $(BOARD_AVB_ALGORITHM)
BOARD_AVB_BOOT_KEY_PATH                         := $(BOARD_AVB_KEY_PATH)
BOARD_AVB_BOOT_ROLLBACK_INDEX                   := 0
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION          := 1
BOARD_AVB_RECOVERY_ALGORITHM                    := $(BOARD_AVB_ALGORITHM)
BOARD_AVB_RECOVERY_KEY_PATH                     := $(BOARD_AVB_KEY_PATH)
BOARD_AVB_RECOVERY_ROLLBACK_INDEX               := 0
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION      := 2
BOARD_AVB_VENDOR_ALGORITHM                      := $(BOARD_AVB_ALGORITHM)
BOARD_AVB_VENDOR_KEY_PATH                       := $(BOARD_AVB_KEY_PATH)
BOARD_AVB_VENDOR_ROLLBACK_INDEX                 := 0
BOARD_AVB_VENDOR_ROLLBACK_INDEX_LOCATION        := 3
BOARD_AVB_ODM_ALGORITHM                         := $(BOARD_AVB_ALGORITHM)
BOARD_AVB_ODM_KEY_PATH                          := $(BOARD_AVB_KEY_PATH)
BOARD_AVB_ODM_ROLLBACK_INDEX                    := 0
BOARD_AVB_ODM_ROLLBACK_INDEX_LOCATION           := 4
BOARD_AVB_VBMETA_SYSTEM                         := system system_ext product
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM               := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH                := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX          := 0
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 5

BOARD_AVB_SYSTEM_ADD_HASHTREE_FOOTER_ARGS       += --hash_algorithm sha256
BOARD_AVB_SYSTEM_EXT_ADD_HASHTREE_FOOTER_ARGS   += --hash_algorithm sha256
BOARD_AVB_PRODUCT_ADD_HASHTREE_FOOTER_ARGS      += --hash_algorithm sha256

BOARD_AVB_SYSTEM_DLKM_ADD_HASHTREE_FOOTER_ARGS  += --hash_algorithm sha256
BOARD_AVB_VENDOR_ADD_HASHTREE_FOOTER_ARGS       += --hash_algorithm sha256
BOARD_AVB_ODM_ADD_HASHTREE_FOOTER_ARGS          += --hash_algorithm sha256
BOARD_AVB_VENDOR_DLKM_ADD_HASHTREE_FOOTER_ARGS  += --hash_algorithm sha256
endif

# Assert
TARGET_OTA_ASSERT_DEVICE := galen,rey

# Boot image
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS := --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_INIT_ARGS += --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)
BOARD_RAMDISK_USE_LZ4 := true
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := true

# Kernel
ifeq ($(TARGET_PREBUILT_KERNEL),)
TARGET_KERNEL_PLATFORM_TARGET := tegra
TARGET_KERNEL_SOURCE          := vendor/nvidia/$(TARGET_KERNEL_PLATFORM_TARGET)
BOARD_KERNEL_IMAGE_NAME       := Image
endif

BOARD_KERNEL_CMDLINE          := firmware_class.path=/vendor/firmware cpufreq.default_governor=performance nouveau.atomic=1 cma=512MB
include device/nvidia/galen/modules.mk

# Recovery
TARGET_RECOVERY_FSTAB := device/nvidia/galen/initfiles/fstab.galen
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += device/nvidia/galen/sepolicy/vendor

# Security Patch Level
VENDOR_SECURITY_PATCH := 2024-12-05

include device/nvidia/t194-common/BoardConfigCommon.mk
