# AV
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.media.avsync=true

# Graphics
ifeq ($(TARGET_GRAPHICS),mesa)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.mesa.loader.driver.override=zink
endif
