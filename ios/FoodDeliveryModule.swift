//
//  FoodDeliveryModule.swift
//  LiveWidgetApp
//
//  Created by KD Tech on 19/08/2025.
//

import Foundation
import ActivityKit

@objc(FoodDelivery)
class FoodDelivery: NSObject {
    
    @objc(checkLiveActivityPermission:)
    func checkLiveActivityPermission(callback: @escaping RCTResponseSenderBlock) {
        if #available(iOS 16.1, *) {
            let isEnabled = ActivityAuthorizationInfo().areActivitiesEnabled
            callback([NSNull(), isEnabled])
        } else {
            callback([NSNull(), false])
        }
    }
    
    @objc(startActivity)
    func startActivity() {
        print("Starting Food Delivery Activity")
        
        if #available(iOS 16.1, *) {
            // Check if Live Activities are enabled
            guard ActivityAuthorizationInfo().areActivitiesEnabled else {
                print("Live Activities are not enabled")
                return
            }
            
            Task {
                do {
                    let foodDeliveryAttributes = FoodDeliveryAttributes(name: "La Pino'z Pizza")
                    let foodDeliveryContentState = FoodDeliveryAttributes.ContentState(
                        value: "Order #12345",
                        orderStatus: "PREPARING YOUR ORDER",
                        estimatedTime: "26 mins"
                    )
                    
                    let activity = try Activity<FoodDeliveryAttributes>.request(
                        attributes: foodDeliveryAttributes,
                        contentState: foodDeliveryContentState,
                        pushType: nil
                    )
                    
                    print("Activity started successfully: \(activity.id)")
                } catch {
                    print("Error starting activity: \(error)")
                }
            }
        } else {
            print("Live Activities not supported on this iOS version")
        }
    }
    
    @objc(updateActivity:estimatedTime:orderStatus:)
    func updateActivity(value: String, estimatedTime: String, orderStatus: String) {
        print("Updating Food Delivery Activity: \(orderStatus)")
        
        if #available(iOS 16.1, *) {
            Task {
                do {
                    for activity in Activity<FoodDeliveryAttributes>.activities {
                        let updatedContentState = FoodDeliveryAttributes.ContentState(
                            value: value,
                            orderStatus: orderStatus,
                            estimatedTime: estimatedTime
                        )
                        await activity.update(using: updatedContentState)
                        print("Activity updated successfully to: \(orderStatus)")
                    }
                } catch {
                    print("Error updating activity: \(error)")
                }
            }
        } else {
            print("Live Activities not supported on this iOS version")
        }
    }
    
    @objc(endActivity)
    func endActivity() {
        print("Ending Food Delivery Activity")
        
        if #available(iOS 16.1, *) {
            Task {
                do {
                    for activity in Activity<FoodDeliveryAttributes>.activities {
                        await activity.end(using: FoodDeliveryAttributes.ContentState(
                            value: "Order #12345",
                            orderStatus: "ORDER DELIVERED SUCCESSFULLY",
                            estimatedTime: "Delivered"
                        ), dismissalPolicy: .immediate)
                        print("Activity ended successfully")
                    }
                } catch {
                    print("Error ending activity: \(error)")
                }
            }
        } else {
            print("Live Activities not supported on this iOS version")
        }
    }
    
    @objc(getActivityCount:)
    func getActivityCount(callback: @escaping RCTResponseSenderBlock) {
        if #available(iOS 16.1, *) {
            let count = Activity<FoodDeliveryAttributes>.activities.count
            callback([NSNull(), count])
        } else {
            callback([NSNull(), 0])
        }
    }
    
    @objc(requiresMainQueueSetup)
    static func requiresMainQueueSetup() -> Bool {
        return false
    }
}
