# 개발 가이드

이 문서는 저장소를 내려받아 라이브러리를 개발하고 검증하는 방법을 설명합니다.

## 프로젝트 구조

[Yarn workspaces](https://yarnpkg.com/features/workspaces)로 관리하는 모노레포입니다.

- 저장소 루트: 라이브러리 패키지 (`src/`, `ios/`, `android/`)
- `example/`: 라이브러리를 사용하는 example 앱

## 개발 환경 준비

Node.js는 [`.nvmrc`](./.nvmrc)에 적힌 버전을 사용합니다.

루트 디렉터리에서 `yarn`을 실행해 의존성을 설치합니다.

```sh
yarn
```

> Yarn workspaces 기반이므로 개발에는 `npm`을 사용할 수 없습니다.

## example 앱 실행

example 앱은 로컬 라이브러리 소스를 직접 사용합니다.

- JavaScript 코드 변경: 다시 빌드하지 않아도 Metro에서 다시 불러오면 반영됩니다.
- 네이티브 코드 변경: example 앱을 다시 빌드해야 반영됩니다.

```sh
# Metro 서버 실행
yarn example start

# Android에서 실행
yarn example android

# iOS에서 실행
yarn example ios
```

New Architecture로 실행 중인지는 Metro 로그에서 확인할 수 있습니다. `"fabric":true`와 `"concurrentRoot":true`가 보이면 됩니다.

```sh
Running "RnHapticsExample" with {"fabric":true,"initialProps":{"concurrentRoot":true},"rootTag":1}
```

### 실기기 연결

- iOS: 기기가 Mac과 같은 Wi-Fi에 연결되어 있어야 Metro에 접속할 수 있습니다. 앱은 빌드할 때 기록된 Mac IP로 접속합니다.
- Android: USB로 연결한 뒤 Metro 포트를 연결합니다. 기기가 여러 대면 `-s <기기ID>`로 대상을 지정합니다.

  ```sh
  adb reverse tcp:8081 tcp:8081
  ```

## 네이티브 코드 편집

- iOS: Xcode에서 `example/ios/RnHapticsExample.xcworkspace`를 열고 `Pods > Development Pods > @junkwon91/rn-haptics`에서 파일을 찾습니다.
- Android: Android Studio에서 `example/android`를 열고 `Android` 보기의 `junkwon91_rn-haptics` 모듈에서 파일을 찾습니다.

> 라이브러리의 `android/` 폴더를 Android Studio에서 단독으로 열면 React Native Gradle 플러그인을 찾지 못해 동기화에 실패합니다. 항상 `example/android`를 엽니다.

## 검증

변경 후 아래 명령이 모두 통과해야 합니다.

```sh
# TypeScript 타입 검사
yarn typecheck

# ESLint 검사 (--fix로 자동 수정)
yarn lint

# Jest 유닛 테스트
yarn test
```

Jest 테스트는 JS 레이어(네이티브 모듈 호출, 비네이티브 fallback)만 검증합니다. 실제 진동은 example 앱을 실기기에서 실행해 확인합니다.

## 스크립트

| 명령                   | 설명                       |
| ---------------------- | -------------------------- |
| `yarn`                 | 의존성 설치                |
| `yarn typecheck`       | TypeScript 타입 검사       |
| `yarn lint`            | ESLint 검사                |
| `yarn test`            | Jest 유닛 테스트           |
| `yarn example start`   | example 앱 Metro 서버 실행 |
| `yarn example android` | example 앱 Android 실행    |
| `yarn example ios`     | example 앱 iOS 실행        |

## 작업 흐름

- 변경은 `main`에서 기능 단위 브랜치를 만들어 진행하고, PR로 병합합니다.
- PR마다 GitHub Actions CI(lint, test, build-library, build-android, build-ios)가 실행되며, 모두 통과한 뒤 병합합니다.
- PR은 하나의 변경에 집중해 작게 유지합니다.

## 행동 강령

[CODE_OF_CONDUCT.md](./CODE_OF_CONDUCT.md)를 따릅니다.
