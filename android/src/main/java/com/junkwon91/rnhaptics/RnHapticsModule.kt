package com.junkwon91.rnhaptics

import android.content.Context
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.Log
import com.facebook.react.bridge.ReactApplicationContext

class RnHapticsModule(reactContext: ReactApplicationContext) :
  NativeRnHapticsSpec(reactContext) {

  override fun trigger(pattern: String) {
    Log.d("RnHaptics", "received pattern: $pattern")

    // pattern별 단발 진동 길이(ms). 정의되지 않은 pattern은 재생하지 않는다.
    val durationMillis: Long = when (pattern) {
      "success" -> 60L
      "warning" -> 90L
      "error" -> 130L
      else -> {
        Log.w("RnHaptics", "unknown pattern: $pattern")
        return
      }
    }

    // API 31(Android 12)부터는 VibratorManager에서 기본 진동기를 가져온다.
    val vibrator: Vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
      val manager = reactApplicationContext.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
      manager.defaultVibrator
    } else {
      @Suppress("DEPRECATION")
      reactApplicationContext.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
    }

    if (!vibrator.hasVibrator()) {
      Log.w("RnHaptics", "vibrator not available")
      return
    }

    // API 26부터는 VibrationEffect를 사용하고, 세기는 기기 기본값(DEFAULT_AMPLITUDE)을 쓴다.
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      val effect = VibrationEffect.createOneShot(durationMillis, VibrationEffect.DEFAULT_AMPLITUDE)
      vibrator.vibrate(effect)
    } else {
      // API 24~25 호환 경로
      @Suppress("DEPRECATION")
      vibrator.vibrate(durationMillis)
    }
  }

  companion object {
    const val NAME = NativeRnHapticsSpec.NAME
  }
}
