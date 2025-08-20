//
//  FoodDeliveryModuleHeader.m
//  LiveWidgetApp
//
//  Created by KD Tech on 19/08/2025.
//

#import <React/RCTBridgeModule.h>

@interface RCT_EXTERN_MODULE (FoodDelivery, NSObject)
RCT_EXTERN_METHOD(startActivity)
RCT_EXTERN_METHOD(updateActivity:(NSString *)value estimatedTime:(NSString *)estimatedTime orderStatus:(NSString *)orderStatus)
RCT_EXTERN_METHOD(endActivity)
RCT_EXTERN_METHOD(getActivityCount:(RCTResponseSenderBlock)callback)
RCT_EXTERN_METHOD(checkLiveActivityPermission:(RCTResponseSenderBlock)callback)
@end
