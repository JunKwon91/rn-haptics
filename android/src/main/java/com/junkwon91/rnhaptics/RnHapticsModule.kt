package com.junkwon91.rnhaptics

import com.facebook.react.bridge.ReactApplicationContext

class RnHapticsModule(reactContext: ReactApplicationContext) :
  NativeRnHapticsSpec(reactContext) {

  override fun trigger(pattern: String) {
    // 6장에서 Vibrator 구현 예정
  }

  companion object {
    const val NAME = NativeRnHapticsSpec.NAME
  }
}
