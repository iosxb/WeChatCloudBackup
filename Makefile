TARGET = iphone:clang:latest:15.0
ARCHS = arm64 arm64e

ifeq ($(SCHEME),roothide)
export THEOS_PACKAGE_SCHEME = roothide
else ifeq ($(SCHEME),rootless)
export THEOS_PACKAGE_SCHEME = rootless
else
unexport THEOS_PACKAGE_SCHEME
endif

export DEBUG = 0
INSTALL_TARGET_PROCESSES = WeChat

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = WeChatCloudBackup

$(TWEAK_NAME)_FILES = Tweak.xm

WeChatCloudBackup_CFLAGS = -fobjc-arc -w -I$(THEOS_PROJECT_DIR)/
WeChatCloudBackup_FRAMEWORKS = UIKit Photos QuartzCore

WeChatCloudBackup_LOGOS_DEFAULT_GENERATOR = internal
CXXFLAGS += -std=c++11

export THEOS_STRICT_LOGOS=0
export ERROR_ON_WARNINGS=0

include $(THEOS_MAKE_PATH)/tweak.mk

clean::
	@echo "Cleaning packages and .theos…"
	@rm -rf packages .theos
