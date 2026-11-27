#import "RnHaptics.h"

@implementation RnHaptics
- (void)trigger:(NSString *)pattern {
  // 5장에서 Core Haptics 구현 예정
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
