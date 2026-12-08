ARCHS = arm64
TARGET := iphone:clang:latest:14.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = KendiHilem
KendiHilem_FILES = Tweak.x
KendiHilem_CFLAGS = -fobjc-arc
KendiHilem_FRAMEWORKS = UIKit Foundation
KendiHilem_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk
