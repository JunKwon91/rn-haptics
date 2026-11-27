/**
 * JS와 네이티브 모듈 사이의 계약(Spec)을 정의하는 파일.
 *
 * Codegen이 이 파일을 읽어 iOS(`NativeRnHapticsSpecJSI`)와
 * Android(`NativeRnHapticsSpec`)의 네이티브 인터페이스를 생성한다.
 * 파일명은 `Native` 접두사로 시작해야 Codegen 대상이 된다.
 */
import { TurboModuleRegistry, type TurboModule } from 'react-native';

// 네이티브 모듈이 구현해야 하는 메서드 목록.
// 여기 선언한 시그니처가 iOS `trigger:` / Android `trigger(pattern: String)`와 일치해야 한다.
export interface Spec extends TurboModule {
  trigger(pattern: string): void;
}

// 네이티브에 'RnHaptics' 이름으로 등록된 TurboModule을 가져온다.
// getEnforcing은 모듈을 찾지 못하면 즉시 에러를 던진다.
export default TurboModuleRegistry.getEnforcing<Spec>('RnHaptics');
