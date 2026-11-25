#import "RnHaptics.h"
#import <UIKit/UIKit.h>
#import <CoreHaptics/CoreHaptics.h>

@interface RnHaptics ()
// strong: 생성한 엔진 객체를 속성에 유지한다.
// nonatomic: 프로퍼티 접근자에 원자적 동기화를 강제하지 않는다.
@property (nonatomic, strong) CHHapticEngine *hapticEngine;
@end


@implementation RnHaptics
- (void)trigger:(NSString *)pattern {
  // 수신한 문자열을 출력해 JavaScript 호출이 연결됐는지 확인한다.
  NSLog(@"[RnHaptics] received pattern: %@", pattern);
  
  // 현재 하드웨어가 Core Haptics 재생을 지원하는지 확인
  if (![CHHapticEngine capabilitiesForHardware].supportsHaptics) {
    // 지원하지 않는 기기라면 이유를 콘솔에 기록한다.
    NSLog(@"[RnHaptics] Core Haptics unsupported");
    return; // trigger: 메서드를 종료합니다.
  }
  
  
  // intensity는 이후 CHHapticEventParameter를 만들 때 사용한다.
  // float: 소수점 숫자를 저장하는 기본 자료형
  float intensity = 0.5f;
  
  // NSString은 == 대신 isEqualToString:으로 문자열의 내용을 비교한다.
  if ([pattern isEqualToString:@"success"]) {
    // success를 받았을 때 실행할 분기
    intensity = 0.8f;
  } else if ([pattern isEqualToString:@"warning"]) {
    // warning를 받았을 때 실행할 분기
    intensity = 0.6f;
  } else if ([pattern isEqualToString:@"error"]){
    // error를 받았을 때 실행할 분기
    intensity = 1.0;
  } else {
    // 정의하지 않은 패턴이면 이후 재생을 하지 않는다.
    NSLog(@"[RnHaptics] unknown pattern: %@", pattern);
    return;
  }
  
  // nil: 아직 오류 객체가 없다는 뜻
  // NSError *: 실패 원인을 담을 객체를 가리킨다.
  NSError *error = nil;
  
  if (self.hapticEngine == nil) {
    // 먼저 [CHHapticEngine alloc]로 객체를 할당한다.
    // 바깥 [...]의 initAndReturnError:는 할당한 객체를 초기화한다.
    // &error는 실패 내용을 기록받을 변수의 주소이다.
    self.hapticEngine = [[CHHapticEngine alloc] initAndReturnError:&error];
    
    // 엔진 초기화 실패 시 다음 단계로 진행하지 않는다.
    if (self.hapticEngine == nil) {
      NSLog(@"[RnHaptics] engine initialization failed: %@", error);
      return;
    }
    
    // 사용하지 않는 엔진을 시스템이 자동 종료하도록 허용한다.
    self.hapticEngine.autoShutdownEnabled = YES;
  }
  
  
  // 이미 선언한 intensity를 사용한다.
  // CHHapticEventParameter는 개별 이벤트의 속성을 나타낸다.
  CHHapticEventParameter *strength = [[CHHapticEventParameter alloc] initWithParameterID:CHHapticEventParameterIDHapticIntensity value:intensity];
  
  // 짧은 햅틱 이벤트 1개를 만든다.
  // @[strength]는 강도 파라미터 하나를 담은 Objective-C 배열이다.
  // relativeTime:0은 패턴 시작과 동시에 실행한다는 의미이다.
  CHHapticEvent *event = [[CHHapticEvent alloc] initWithEventType:CHHapticEventTypeHapticTransient parameters:@[strength] relativeTime:0];
  
  // @[event]: 위에서 만든 이벤트 한 개를 담은 배열이다.
  // @[]: 추가적인 동적 파라미터가 없다는 의미의 빈 배열이다.
  // error:&error: 패턴 생성 실패 이유를 받는다.
  CHHapticPattern *hapticPattern = [[CHHapticPattern alloc] initWithEvents:@[event] parameters:@[] error:&error];
  
  // nil이면 패턴을 만들지 못했으므로 중단한다.
  if (hapticPattern == nil) {
    NSLog(@"[RnHaptics] pattern creation failed: %@", error);
    return;
  }
  
  // id<CHHapticPatternPlayer>는 플레이어 프로토콜을 구현한 객체 타입이다.
  // 앞에서 만든 hapticPattern을 실제 재생할 플레이어를 만든다.
  id<CHHapticPatternPlayer> player = [self.hapticEngine createPlayerWithPattern:hapticPattern error:&error];
  
  // 플레이어를 만들지 못했다면 재생하지 않는다.
  if (player == nil) {
    NSLog(@"[RnHaptics] player creation failed: %@", error);
    return;
  }
  
  // 햅틱 엔진을 시작한다.(실패하면 중단)
  if(![self.hapticEngine startAndReturnError:&error]) {
    NSLog(@"[RnHaptics] engine start failed: %@", error);
    return;
  }
  
  // 준비한 패턴을 가능한 즉시 재생한다.
  if (![player startAtTime:CHHapticTimeImmediate error:&error]) {
    NSLog(@"[RnHaptics] playback failed: %@", error);
  }
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeRnHapticsSpecJSI>(params);
}

+ (NSString *)moduleName
{
  return @"RnHaptics";
}

@end
