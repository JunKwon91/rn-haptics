# @junkwon91/rn-haptics

React Native New Architecture(TurboModule) 기반의 햅틱 라이브러리입니다.
iOS에서는 Core Haptics, Android에서는 Vibrator API를 사용하며, `trigger(pattern)` 하나로 햅틱을 요청합니다.

## 설치

> 개인 프로젝트용 라이브러리로, npm에는 배포하지 않습니다.
> 동작은 저장소의 [example 앱](example/src/App.tsx)에서 확인할 수 있습니다.

네이티브 코드가 포함되어 있으므로 앱에 연결한 뒤에는 앱을 다시 빌드해야 합니다. iOS는 `pod install`을 실행합니다.

## 요구 사항

- React Native New Architecture(TurboModule) 환경
- Expo Go에서는 동작하지 않습니다. 네이티브 코드가 포함되어 있어 development build가 필요합니다.
- Android: minSdk 24
- iOS: React Native 기본 최소 버전

## 사용법

```tsx
import { Button, View } from 'react-native';
import { trigger } from '@junkwon91/rn-haptics';

export function HapticsExample() {
  return (
    <View>
      <Button title="Success" onPress={() => trigger('success')} />
      <Button title="Warning" onPress={() => trigger('warning')} />
      <Button title="Error" onPress={() => trigger('error')} />
    </View>
  );
}
```

## API

### `trigger(pattern: string): void`

`pattern`에 해당하는 햅틱을 한 번 재생합니다. 반환값은 없습니다.

| pattern      | iOS (Core Haptics 강도)        | Android (진동 시간)            |
| ------------ | ------------------------------ | ------------------------------ |
| `success`    | 0.8                            | 60ms                           |
| `warning`    | 0.6                            | 90ms                           |
| `error`      | 1.0                            | 130ms                          |
| 그 외 문자열 | 재생하지 않고 경고 로그만 남김 | 재생하지 않고 경고 로그만 남김 |

- iOS는 짧은 단발 햅틱(transient)의 강도로, Android는 기기 기본 세기의 단발 진동 길이로 pattern을 구분합니다. 두 플랫폼의 체감이 같다고 보장하지 않습니다.
- 햅틱을 지원하지 않는 기기에서는 재생하지 않고 로그만 남깁니다.
- web 등 네이티브가 아닌 플랫폼에서 호출하면 에러를 던집니다.

## 동작 확인 환경

| 플랫폼  | 기기 / OS                              | 확인한 내용                                      |
| ------- | -------------------------------------- | ------------------------------------------------ |
| iOS     | iPhone 15 Pro Max / iOS 18.5           | 3개 pattern 재생, 반복 호출, 미지원 pattern 처리 |
| Android | Galaxy S22 Ultra / Android 15 (API 35) | 3개 pattern 재생, 반복 호출, 미지원 pattern 처리 |

React Native 0.85 example 앱에서 확인했습니다.

## 개발

```sh
# 의존성 설치
yarn

# 테스트 / 타입 검사 / 린트
yarn test
yarn typecheck
yarn lint

# example 앱 실행
yarn example start
yarn example ios
yarn example android
```

- iOS 실기기는 Mac과 같은 Wi-Fi에 연결되어 있어야 Metro에 접속할 수 있습니다.
- Android 실기기는 USB 연결 후 `adb reverse tcp:8081 tcp:8081`이 필요합니다.

프로젝트 구조, 네이티브 코드 편집 위치, 작업 흐름은 [개발 가이드(CONTRIBUTING.md)](CONTRIBUTING.md)를 참고하세요.

## 참고 자료

- React Native: [Turbo Native Modules](https://reactnative.dev/docs/turbo-native-modules-introduction), [Codegen](https://reactnative.dev/docs/the-new-architecture/what-is-codegen)
- 프로젝트 생성: [create-react-native-library](https://callstack.github.io/react-native-builder-bob/create)
- iOS: [Core Haptics](https://developer.apple.com/documentation/corehaptics)
- Android: [Vibrator](https://developer.android.com/reference/android/os/Vibrator), [VibratorManager](https://developer.android.com/reference/android/os/VibratorManager), [VibrationEffect](https://developer.android.com/reference/android/os/VibrationEffect)
- 테스트: [Jest Mock Functions](https://jestjs.io/docs/mock-functions)

## 라이선스

MIT

---

Made with [create-react-native-library](https://github.com/callstack/react-native-builder-bob)
