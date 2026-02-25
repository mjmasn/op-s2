#ifdef RCT_NEW_ARCH_ENABLED
#import <RNOPS2Spec/RNOPS2Spec.h>
@interface OPS2 : NSObject <NativeOPS2Spec>
@end
#else
#import <React/RCTBridgeModule.h>
@interface OPS2 : NSObject <RCTBridgeModule>
@end
#endif
