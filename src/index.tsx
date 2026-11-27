/**
 * 라이브러리의 공개 진입점.
 *
 * 사용하는 쪽은 `import { trigger } from '@junkwon91/rn-haptics'`로 가져온다.
 * './trigger'는 번들러가 플랫폼에 맞게 선택한다.
 * - iOS/Android: trigger.native.tsx (네이티브 모듈 호출)
 * - 그 외(web 등): trigger.tsx (미지원 에러)
 */
export { trigger } from './trigger';
