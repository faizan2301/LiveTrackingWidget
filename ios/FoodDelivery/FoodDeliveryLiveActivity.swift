//
//  FoodDeliveryLiveActivity.swift
//  FoodDelivery
//
//  Created by KD Tech on 20/08/2025.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct FoodDeliveryAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var value: String
        var orderStatus: String
        var estimatedTime: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct FoodDeliveryLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FoodDeliveryAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack(spacing: 16) {
                // Header with restaurant name and logo
                HStack {
                    Text(context.attributes.name)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("zomato")
                        .font(.caption)
                        .fontWeight(.medium)
                        .italic()
                        .foregroundColor(.white)
                }
                
                // Order status
                Text(context.state.orderStatus)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .textCase(.uppercase)
                
                // Arrival time
                HStack {
                    Text("Arriving in")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    
                    Text(context.state.estimatedTime)
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                }
                
                // Dynamic Progress timeline with moving rider
                VStack(spacing: 8) {
                    // Timeline with rider position
                    ZStack {
                        // Background timeline
                        HStack(spacing: 0) {
                            // Start point
                            VStack {
                                ZStack {
                                    Circle()
                                        .fill(Color.gray.opacity(0.3))
                                        .frame(width: 20, height: 20)
                                    
                                    Image(systemName: "flag")
                                        .font(.caption2)
                                        .foregroundColor(.white)
                                }
                                Text("Start")
                                    .font(.caption2)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            // Dashed line to restaurant
                            Rectangle()
                                .fill(Color.white.opacity(0.3))
                                .frame(height: 1)
                                .overlay(
                                    HStack(spacing: 2) {
                                        ForEach(0..<15, id: \.self) { _ in
                                            Rectangle()
                                                .fill(Color.white.opacity(0.6))
                                                .frame(width: 3, height: 1)
                                        }
                                    }
                                )
                                .padding(.horizontal, 8)
                            
                            // Restaurant icon
                            VStack {
                                ZStack {
                                    Circle()
                                        .fill(getRestaurantColor(context.state.orderStatus))
                                        .frame(width: 24, height: 24)
                                    
                                    Image(systemName: "fork.knife")
                                        .font(.caption)
                                        .foregroundColor(.black)
                                }
                                Text("Restaurant")
                                    .font(.caption2)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            // Dashed line to home
                            Rectangle()
                                .fill(Color.white.opacity(0.3))
                                .frame(height: 1)
                                .overlay(
                                    HStack(spacing: 2) {
                                        ForEach(0..<15, id: \.self) { _ in
                                            Rectangle()
                                                .fill(Color.white.opacity(0.6))
                                                .frame(width: 3, height: 1)
                                        }
                                    }
                                )
                                .padding(.horizontal, 8)
                            
                            // Home icon
                            VStack {
                                ZStack {
                                    Circle()
                                        .fill(getHomeColor(context.state.orderStatus))
                                        .frame(width: 24, height: 24)
                                    
                                    Image(systemName: "house.fill")
                                        .font(.caption)
                                        .foregroundColor(.black)
                                }
                                Text("Home")
                                    .font(.caption2)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                        }
                        
                        // Moving rider icon with animation
                        HStack {
                            Spacer()
                                .frame(width: getRiderPosition(context.state.orderStatus))
                            
                            VStack {
                                Image(systemName: "scooter")
                                    .font(.title2)
                                    .foregroundColor(getVehicleColor(context.state.orderStatus))
                                    .background(
                                        Circle()
                                            .fill(Color.black.opacity(0.8))
                                            .frame(width: 32, height: 32)
                                    )
                                    .offset(y: -8)
                                    .animation(.easeInOut(duration: 0.5), value: getRiderPosition(context.state.orderStatus))
                            }
                            
                            Spacer()
                        }
                    }
                    
                    // Progress indicators
                    HStack(spacing: 8) {
                        Circle()
                            .fill(getProgressColor(context.state.orderStatus, "confirmed"))
                            .frame(width: 8, height: 8)
                        Text("Confirmed")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                        
                        Circle()
                            .fill(getProgressColor(context.state.orderStatus, "preparing"))
                            .frame(width: 8, height: 8)
                        Text("Preparing")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                        
                        Circle()
                            .fill(getProgressColor(context.state.orderStatus, "onway"))
                            .frame(width: 8, height: 8)
                        Text("On way")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                        
                        Circle()
                            .fill(getProgressColor(context.state.orderStatus, "arrived"))
                            .frame(width: 8, height: 8)
                        Text("Arrived")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                        
                        Circle()
                            .fill(getProgressColor(context.state.orderStatus, "delivered"))
                            .frame(width: 8, height: 8)
                        Text("Delivered")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                
                // Vehicle position indicator
                HStack {
                    Spacer()
                    Text(getVehiclePositionText(context.state.orderStatus))
                        .font(.caption)
                        .foregroundColor(.green)
                        .fontWeight(.medium)
                    Spacer()
                }
            }
            .padding(16)
            .background(Color.black)
            .activityBackgroundTint(Color.black)
            .activitySystemActionForegroundColor(Color.white)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here
                DynamicIslandExpandedRegion(.leading) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(context.attributes.name)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                        
                        Text(context.state.orderStatus)
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                
                DynamicIslandExpandedRegion(.trailing) {
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("Arriving in")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.8))
                        Text(context.state.estimatedTime)
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.green)
                    }
                }
                
                DynamicIslandExpandedRegion(.bottom) {
                    HStack(spacing: 12) {
                        // Progress indicators
                        HStack(spacing: 6) {
                            Circle()
                                .fill(getProgressColor(context.state.orderStatus, "confirmed"))
                                .frame(width: 6, height: 6)
                            Text("Confirmed")
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.8))
                            
                            Spacer()
                            
                            Circle()
                                .fill(getProgressColor(context.state.orderStatus, "preparing"))
                                .frame(width: 6, height: 6)
                            Text("Preparing")
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.8))
                            
                            Spacer()
                            
                            Circle()
                                .fill(getProgressColor(context.state.orderStatus, "onway"))
                                .frame(width: 6, height: 6)
                            Text("On way")
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.8))
                            
                            Spacer()
                            
                            Circle()
                                .fill(getProgressColor(context.state.orderStatus, "arrived"))
                                .frame(width: 6, height: 6)
                            Text("Arrived")
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.8))
                            
                            Spacer()
                            
                            Circle()
                                .fill(getProgressColor(context.state.orderStatus, "delivered"))
                                .frame(width: 6, height: 6)
                            Text("Delivered")
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                }
            } compactLeading: {
                Image(systemName: "scooter")
                    .foregroundColor(getVehicleColor(context.state.orderStatus))
                    .font(.caption)
            } compactTrailing: {
                Text(context.state.estimatedTime)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundColor(.green)
            } minimal: {
                Image(systemName: "scooter")
                    .foregroundColor(getVehicleColor(context.state.orderStatus))
                    .font(.caption2)
            }
            .widgetURL(URL(string: "zomato://"))
            .keylineTint(Color.red)
        }
    }
}

// Helper functions for dynamic colors and text
func getVehicleColor(_ orderStatus: String) -> Color {
    switch orderStatus.uppercased() {
    case "PREPARING YOUR ORDER":
        return .orange // Driver heading to restaurant
    case "ON THE WAY":
        return .blue // Driver heading to user
    case "DRIVER ARRIVED":
        return .green // Driver arrived at user location
    case "NEARBY":
        return .green // Driver near user
    case "ORDER DELIVERED SUCCESSFULLY":
        return .gray // Delivery completed
    default:
        return .red
    }
}

func getRestaurantColor(_ orderStatus: String) -> Color {
    switch orderStatus.uppercased() {
    case "PREPARING YOUR ORDER":
        return .green // Restaurant is active
    case "ON THE WAY", "DRIVER ARRIVED", "NEARBY", "ORDER DELIVERED SUCCESSFULLY":
        return .gray // Restaurant phase completed
    default:
        return .white
    }
}

func getHomeColor(_ orderStatus: String) -> Color {
    switch orderStatus.uppercased() {
    case "PREPARING YOUR ORDER":
        return .gray // Not reached yet
    case "ON THE WAY":
        return .orange // En route
    case "DRIVER ARRIVED":
        return .green // Driver arrived
    case "NEARBY":
        return .green // Almost there
    case "ORDER DELIVERED SUCCESSFULLY":
        return .green // Delivered
    default:
        return .white
    }
}

func getProgressColor(_ orderStatus: String, _ stage: String) -> Color {
    switch orderStatus.uppercased() {
    case "PREPARING YOUR ORDER":
        return stage == "confirmed" || stage == "preparing" ? .green : .gray.opacity(0.3)
    case "ON THE WAY":
        return stage == "confirmed" || stage == "preparing" || stage == "onway" ? .green : .gray.opacity(0.3)
    case "DRIVER ARRIVED":
        return stage == "confirmed" || stage == "preparing" || stage == "onway" || stage == "arrived" ? .green : .gray.opacity(0.3)
    case "NEARBY":
        return stage == "confirmed" || stage == "preparing" || stage == "onway" ? .green : .gray.opacity(0.3)
    case "ORDER DELIVERED SUCCESSFULLY":
        return .green // All stages completed
    default:
        return .gray.opacity(0.3)
    }
}

func getVehiclePositionText(_ orderStatus: String) -> String {
    switch orderStatus.uppercased() {
    case "PREPARING YOUR ORDER":
        return "🚗 Driver heading to restaurant"
    case "ON THE WAY":
        return "🛵 Driver heading to you"
    case "DRIVER ARRIVED":
        return "📍 Driver arrived at your location"
    case "NEARBY":
        return "📍 Driver is nearby"
    case "ORDER DELIVERED SUCCESSFULLY":
        return "✅ Order delivered"
    default:
        return "🚗 Driver on the way"
    }
}

// Function to calculate rider position on timeline
func getRiderPosition(_ orderStatus: String) -> CGFloat {
    switch orderStatus.uppercased() {
    case "PREPARING YOUR ORDER":
        return 20 // At start, heading to restaurant
    case "ON THE WAY":
        return 120 // Past restaurant, heading to user
    case "DRIVER ARRIVED":
        return 240 // At user's location
    case "NEARBY":
        return 200 // Near user's location
    case "ORDER DELIVERED SUCCESSFULLY":
        return 280 // At destination
    default:
        return 20
    }
}

extension FoodDeliveryAttributes {
    fileprivate static var preview: FoodDeliveryAttributes {
        FoodDeliveryAttributes(name: "La Pino'z Pizza")
    }
}

extension FoodDeliveryAttributes.ContentState {
    fileprivate static var preview: FoodDeliveryAttributes.ContentState {
        FoodDeliveryAttributes.ContentState(
            value: "Order #12345",
            orderStatus: "PREPARING YOUR ORDER",
            estimatedTime: "26 mins"
        )
     }
     
     fileprivate static var delivered: FoodDeliveryAttributes.ContentState {
         FoodDeliveryAttributes.ContentState(
             value: "Order #12345",
             orderStatus: "ORDER DELIVERED SUCCESSFULLY",
             estimatedTime: "Delivered"
         )
     }
}


