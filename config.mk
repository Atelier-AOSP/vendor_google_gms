#
# SPDX-FileCopyrightText: 2020 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Artifact path requirement allowlist
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/app/GoogleExtShared/GoogleExtShared.apk \
    system/app/GooglePrintRecommendationService/GooglePrintRecommendationService.apk \
    system/etc/default-permissions/default-permissions_googleprintrecommendationservice.xml \
    system/etc/permissions/privapp-permissions-google.xml \
    system/etc/sysconfig/preinstalled-packages-pixel-system.xml \
    system/priv-app/GooglePackageInstaller/GooglePackageInstaller.apk \
    system/priv-app/TagGoogle/TagGoogle.apk

# AOJ configuration
PRODUCT_PRODUCT_PROPERTIES += \
    aoj.feature.contract=true

# Binary transparency
PRODUCT_PRODUCT_PROPERTIES += \
    android.transparency.enabled=true \
    android.transparency.prevalence_url=androidbinarytransparency.googleapis.com \
    android.transparency.roots_url=https://android.googleapis.com/attestation/root

# CarrierSetup configuration
PRODUCT_PRODUCT_PROPERTIES += \
    ro.carriersetup.vzw_consent_page=true

# Client ID configuration
PRODUCT_PRODUCT_PROPERTIES += \
    ro.com.google.clientidbase=android-google

# Gboard configuration
PRODUCT_PRODUCT_PROPERTIES += \
    ro.com.google.ime.system_lm_dir=/product/usr/share/ime/google/d3_lms \
    ro.com.google.ime.theme_id=5

# Google Play services configuration
PRODUCT_PRODUCT_PROPERTIES += \
    ro.atrace.core.services=com.google.android.gms,com.google.android.gms.ui,com.google.android.gms.persistent \
    ro.error.receiver.system.apps=com.google.android.gms

# Legal configuration
PRODUCT_PRODUCT_PROPERTIES += \
    pixel_legal_joint_permission=true \
    pixel_legal_joint_permission_v2=true

# Mobile data provisioning
PRODUCT_VENDOR_PROPERTIES += \
    ro.com.android.prov_mobiledata=false

# OPA configuration
PRODUCT_PRODUCT_PROPERTIES += \
    ro.opa.eligible_device=true

# StorageManager configuration
PRODUCT_PRODUCT_PROPERTIES += \
    ro.storage_manager.enabled=false \
    ro.storage_manager.show_opt_in=false

# SUW configuration
PRODUCT_PRODUCT_PROPERTIES += \
    com.google.android.setupwizard.complianceDate=2026-04-01 \
    ro.setupwizard.esim_cid_ignore=00000001 \
    setupwizard.feature.baseline_setupwizard_enabled=true \
    setupwizard.feature.default_locale_enhancement_enabled=true \
    setupwizard.feature.device_info_icon_enabled=true \
    setupwizard.feature.enable_delightful_setup=true \
    setupwizard.feature.enable_parental_notice_activity=true \
    setupwizard.feature.enable_parental_setup=true \
    setupwizard.feature.enable_quick_start_flow=true \
    setupwizard.feature.enable_restore_anytime=true \
    setupwizard.feature.enable_setup_companion=true \
    setupwizard.feature.is_suw_onboarding_contract_enabled=true \
    setupwizard.feature.joined_up_loading=true \
    setupwizard.feature.locale_agnostic_enabled=true \
    setupwizard.feature.multiworker=true \
    setupwizard.feature.one_tap_enabled=true \
    setupwizard.feature.osmigration=true \
    setupwizard.feature.provisioning_profile_mode=true \
    setupwizard.feature.show_digital_warranty=true \
    setupwizard.feature.show_pai_screen_in_main_flow.carrier1839=false \
    setupwizard.feature.show_pixel_tos=true \
    setupwizard.feature.skip_button_use_mobile_data.carrier1839=true \
    setupwizard.personal_safety_suw_enabled=true \
    setupwizard.theme=glif_expressive

PRODUCT_PRODUCT_PROPERTIES += \
    setupwizard.personal_safety_suw_satellite_sos_visible=false

# Use gestures by default
PRODUCT_PROPERTY_OVERRIDES += \
    ro.boot.vendor.overlay.theme=com.android.internal.systemui.navbar.gestural;com.google.android.systemui.gxoverlay

# WFC Activation
PRODUCT_PRODUCT_PROPERTIES += \
    ro.gwfcactivation.disabled_carriers=1492

# SELinux
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    hardware/google/pixel-sepolicy/flipendo \
    hardware/google/pixel-sepolicy/turbo_adapter/private

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    hardware/google/pixel-sepolicy/turbo_adapter/public

$(call inherit-product, vendor/google/gms/common/common-vendor.mk)
$(call inherit-product, vendor/google/gms_mainline/config.mk)
