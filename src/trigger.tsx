/**
 * 네이티브가 아닌 플랫폼(web 등)에서 사용하는 trigger 구현.
 *
 * 햅틱 네이티브 모듈이 없는 환경이므로 호출 즉시 에러를 던져
 * 지원하지 않는 플랫폼임을 알린다.
 */

// _pattern: 네이티브 구현과 시그니처를 맞추기 위한 매개변수로, 사용하지 않는다.
export function trigger(_pattern: string): void {
  throw new Error(
    "'@junkwon91/rn-haptics' is only supported on native platforms."
  );
}
