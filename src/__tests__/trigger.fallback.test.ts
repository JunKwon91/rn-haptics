import { describe, expect, it, jest } from '@jest/globals';

// Jest preset은 '../trigger'를 trigger.native.tsx로 해석하므로
// 확장자를 붙인 경로로 비네이티브 구현(trigger.tsx)을 직접 불러온다.
const { trigger } =
  jest.requireActual<typeof import('../trigger')>('../trigger.tsx');

describe('trigger fallback', () => {
  it('지원하지 않는 플랫폼에서는 명시적 오류를 던진다.', () => {
    expect(() => trigger('success')).toThrow(
      "'@junkwon91/rn-haptics' is only supported on native platforms."
    );
  });
});
