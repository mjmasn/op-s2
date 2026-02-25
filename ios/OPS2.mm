#import "OPS2.h"
#import "bindings.h"
#import <React/RCTBridge+Private.h>
#import <React/RCTUtils.h>
#import <ReactCommon/RCTTurboModule.h>
#import <jsi/jsi.h>

@implementation OPS2

RCT_EXPORT_MODULE()

RCT_EXPORT_BLOCKING_SYNCHRONOUS_METHOD(install) {
  RCTBridge *bridge = [RCTBridge currentBridge];

  using namespace facebook;

  jsi::Runtime *jsiRuntime = nullptr;
  std::shared_ptr<react::CallInvoker> callInvoker = nullptr;

  // Try bridgeless mode first (new architecture)
  RCTCxxBridge *cxxBridge = (RCTCxxBridge *)bridge;
  if (cxxBridge != nil && cxxBridge.runtime != nullptr) {
    jsiRuntime = (jsi::Runtime *)cxxBridge.runtime;
    callInvoker = bridge.jsCallInvoker;
  }

  if (jsiRuntime == nil) {
    return @false;
  }

  ops2::install(*jsiRuntime, callInvoker);

  return @true;
}

#ifdef RCT_NEW_ARCH_ENABLED
- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
  return std::make_shared<facebook::react::NativeOPS2SpecJSI>(params);
}
#endif

@end
