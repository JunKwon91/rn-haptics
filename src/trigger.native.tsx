/**
 * iOS/Android에서 사용하는 trigger 구현.
 *
 * `.native` 확장자가 붙어 있어 네이티브 플랫폼 번들에서만 선택된다.
 * 실제 햅틱 재생은 네이티브 모듈이 담당한다.
 * - iOS: Core Haptics (ios/RnHaptics.mm)
 * - Android: Vibrator (android/.../RnHapticsModule.kt)
 */
import RnHaptics from './NativeRnHaptics';

// pattern('success' | 'warning' | 'error')을 네이티브 모듈에 그대로 전달한다.
// 정의되지 않은 pattern은 네이티브에서 로그만 남기고 무시한다.
export function trigger(pattern: string): void {
  RnHaptics.trigger(pattern);
}
