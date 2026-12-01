#import "RnHaptics.h"
#import <UIKit/UIKit.h>
#import <CoreHaptics/CoreHaptics.h>

@interface RnHaptics ()
// 재사용할 Core Haptics 엔진. 첫 호출 때 생성한다.
@property (nonatomic, strong) CHHapticEngine *hapticEngine;
@end


@implementation RnHaptics
- (void)trigger:(NSString *)pattern {
  NSLog(@"[RnHaptics] received pattern: %@", pattern);
  
  // 햅틱을 지원하지 않는 기기에서는 재생하지 않는다.
  if (![CHHapticEngine capabilitiesForHardware].supportsHaptics) {
    NSLog(@"[RnHaptics] Core Haptics unsupported");
    return;
  }
  
  
  // pattern별 transient 햅틱 강도(0.0~1.0). 정의되지 않은 pattern은 재생하지 않는다.
  float intensity = 0.5f;
  
  if ([pattern isEqualToString:@"success"]) {
    intensity = 0.8f;
  } else if ([pattern isEqualToString:@"warning"]) {
    intensity = 0.6f;
  } else if ([pattern isEqualToString:@"error"]){
    intensity = 1.0;
  } else {
    NSLog(@"[RnHaptics] unknown pattern: %@", pattern);
    return;
  }
  
  NSError *error = nil;
  
  // 엔진은 처음 필요할 때 만들고 이후 재사용한다.
  if (self.hapticEngine == nil) {
    self.hapticEngine = [[CHHapticEngine alloc] initAndReturnError:&error];
    
    if (self.hapticEngine == nil) {
      NSLog(@"[RnHaptics] engine initialization failed: %@", error);
      return;
    }
    
    // 유휴 상태의 엔진은 시스템이 종료하도록 두고, 재생 직전에 다시 시작한다.
    self.hapticEngine.autoShutdownEnabled = YES;
  }
  
  
  // 강도 파라미터 하나를 가진 단발(transient) 이벤트로 패턴을 만든다.
  CHHapticEventParameter *strength = [[CHHapticEventParameter alloc] initWithParameterID:CHHapticEventParameterIDHapticIntensity value:intensity];
  CHHapticEvent *event = [[CHHapticEvent alloc] initWithEventType:CHHapticEventTypeHapticTransient parameters:@[strength] relativeTime:0];
  CHHapticPattern *hapticPattern = [[CHHapticPattern alloc] initWithEvents:@[event] parameters:@[] error:&error];
  
  if (hapticPattern == nil) {
    NSLog(@"[RnHaptics] pattern creation failed: %@", error);
    return;
  }
  
  id<CHHapticPatternPlayer> player = [self.hapticEngine createPlayerWithPattern:hapticPattern error:&error];
  
  if (player == nil) {
    NSLog(@"[RnHaptics] player creation failed: %@", error);
    return;
  }
  
  if(![self.hapticEngine startAndReturnError:&error]) {
    NSLog(@"[RnHaptics] engine start failed: %@", error);
    return;
  }
  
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
