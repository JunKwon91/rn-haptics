import RnHaptics from './NativeRnHaptics';

export function trigger(pattern: string): void {
  RnHaptics.trigger(pattern);
}
