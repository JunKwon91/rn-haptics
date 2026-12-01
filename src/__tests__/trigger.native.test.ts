import { beforeEach, describe, expect, it, jest } from '@jest/globals';

// 네이티브 TurboModule을 호출 기록만 남기는 mock으로 대체한다.
jest.mock('../NativeRnHaptics', () => ({
  __esModule: true, // default import가 mock의 default를 가리키도록 한다.
  default: {
    trigger: jest.fn(),
  },
}));

import { trigger } from '../trigger.native';
import RnHaptics from '../NativeRnHaptics';

const mockNativeTrigger = jest.mocked(RnHaptics.trigger);

describe('trigger.native', () => {
  beforeEach(() => {
    mockNativeTrigger.mockClear();
  });

  it.each(['success', 'warning', 'error'])(
    '%s 패턴을 네이티브 모듈에 그대로 전달한다.',
    (pattern) => {
      trigger(pattern);

      expect(mockNativeTrigger).toHaveBeenCalledTimes(1);
      expect(mockNativeTrigger).toHaveBeenCalledWith(pattern);
    }
  );
});
