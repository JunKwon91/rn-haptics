import { beforeEach, describe, expect, it, jest } from '@jest/globals';

// 네이티브 TurboModule 대신 가짜 함수를 준비한다.
jest.mock('../NativeRnHaptics', () => ({
  __esModule: true, // default export 형태를 유지
  default: {
    trigger: jest.fn(), // 호출을 기록하는 mock 함수
  },
}));

// 검증할 실제 JS 래퍼 함수를 불러온다
import { trigger } from '../trigger.native';

// mock으로 대체된 TurboModule 객체를 불러온다.
import RnHaptics from '../NativeRnHaptics';

// 호출 횟수와 인자 검증에 필요한 Jest mock 타입이다.
const mockNativeTrigger = jest.mocked(RnHaptics.trigger);

describe('trigger.native', () => {
  // 각 테스트 전에 호출 기록을 초기화한다.
  beforeEach(() => {
    mockNativeTrigger.mockClear();
  });

  it.each(['success', 'warning', 'error'])(
    '%s 패턴을 네이티브 모듈에 그대로 전달한다.',
    (pattern) => {
      // JS 래퍼를 호출한다.
      trigger(pattern);

      // 정확히 한 번 호출했는지 확인한다.
      expect(mockNativeTrigger).toHaveBeenCalledTimes(1);

      // 입력한 문자열을 그대로 전달했는지 확인한다.
      expect(mockNativeTrigger).toHaveBeenCalledWith(pattern);
    }
  );
});
