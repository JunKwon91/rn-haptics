package com.junkwon91.rnhaptics

import com.facebook.react.bridge.ReactApplicationContext

class RnHapticsModule(reactContext: ReactApplicationContext) :
  NativeRnHapticsSpec(reactContext) {

  override fun multiply(a: Double, b: Double): Double {
    return a * b
  }

  companion object {
    const val NAME = NativeRnHapticsSpec.NAME
  }
}
