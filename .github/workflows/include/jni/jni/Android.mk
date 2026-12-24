
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := nexus
LOCAL_SRC_FILES := src/nexus.cpp

LOCAL_C_INCLUDES := $(LOCAL_PATH)/../include

LOCAL_CPPFLAGS := -std=c++11

include $(BUILD_SHARED_LIBRARY)
