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

    // 각 경우에 Long 타입의 진동 시간을 정한다.
    val durationMillis: Long = when (pattern) {
      "success" -> 60L // 성공: 짧은 진동
      "warning" -> 90L // 경고: 중간 진동
      "error" -> 130L  // 오류: 조금 더 긴 진동
      else -> {
        // 지원하지 않는 패턴은 로그만 남기고 종료한다.
        Log.w("RnHaptics", "unknown pattern: $pattern")
        return
      }
    }

    // Android OS 버전별로 진동기 객체를 가져온다.
    // VibratorManager는 API 31 이상에서만 사용한다.
    val vibrator: Vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
      // Android 12 이상: manager에서 기본 진동기를 가져온다.
      val manager = reactApplicationContext.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
      manager.defaultVibrator
    } else {
      // Android 11 이하: 기존 시스템 서비스에서 Vibrator를 가져온다.
      @Suppress("DEPRECATION")
      reactApplicationContext.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
    }

    // 기기에 진동기가 없으면 실행을 중단한다.
    if (!vibrator.hasVibrator()) {
      Log.w("RnHaptics", "vibrator not available")
      return
    }

    // API 26부터는 VibrationEffect를 만들어 진동한다.
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      // DEFAULT_AMPLITUDE는 시스템/기기 기본 진동 강도를 사용한다.
      val effect = VibrationEffect.createOneShot(durationMillis, VibrationEffect.DEFAULT_AMPLITUDE)
      vibrator.vibrate(effect)
    } else {
      // API 25 이하 기기용 호환 경로
      // 오래된 vibrate(long) API는 API 26부터 deprecated이다.
      @Suppress("DEPRECATION")
      vibrator.vibrate(durationMillis)
    }
  }

  companion object {
    const val NAME = NativeRnHapticsSpec.NAME
  }
}
