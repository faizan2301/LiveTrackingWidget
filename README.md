# 🍕 Food Delivery Live Activity App

A React Native iOS app that demonstrates Live Activities for food delivery tracking, similar to Zomato and other food delivery apps.

## ✨ Features

### 🚗 Dynamic Vehicle Movement
- **Real-time vehicle tracking** with visual progress indicators
- **Color-coded stages** that change based on delivery progress:
  - 🚗 **Orange**: Driver heading to restaurant
  - 🛵 **Blue**: Driver heading to user
  - 📍 **Light Blue**: Driver nearby
  - ✅ **Green**: Order delivered

### 📱 Live Activity Widget
- **Zomato-style dark theme** with restaurant branding
- **Dynamic progress timeline** showing:
  - Vehicle position with real-time updates
  - Restaurant status (active/completed)
  - Home destination status
- **Vehicle position text** that updates based on current stage
- **Dynamic Island support** with compact, expanded, and minimal views

### 🔐 Smart Permission Handling
- **Automatic permission checking** on app launch
- **Visual permission status** indicator
- **Disabled controls** when permissions are not granted
- **Helpful alerts** guiding users to enable Live Activities

### 📊 Order Flow Management
- **5-stage delivery process**:
  1. **Idle**: Ready to start
  2. **Preparing**: Driver heading to restaurant
  3. **On The Way**: Driver heading to user
  4. **Nearby**: Driver is nearby
  5. **Delivered**: Order completed

## 🚀 How to Use

### Prerequisites
- iOS 16.1+ (required for Live Activities)
- Xcode 15+
- React Native 0.74+

### Setup
1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd LiveWidgetApp
   ```

2. **Install dependencies**
   ```bash
   npm install
   cd ios && pod install && cd ..
   ```

3. **Enable Live Activities**
   - Go to **Settings > Privacy & Security > Live Activities**
   - Enable Live Activities for the app

4. **Run the app**
   ```bash
   npx react-native run-ios
   ```

### Testing the Live Activity
1. **Start the app** and check if Live Activities are enabled
2. **Tap "Start Food Delivery"** to begin tracking
3. **Progress through stages**:
   - Driver heading to restaurant
   - Driver picked up order
   - Driver heading to you
   - Driver is nearby
   - Order delivered
4. **Check your device**:
   - **Lock screen**: Shows the Live Activity widget
   - **Dynamic Island**: Displays compact view
   - **Long press Dynamic Island**: Shows expanded view

## 🎨 Live Activity Features

### Visual Elements
- **Restaurant name** (La Pino'z Pizza)
- **Zomato branding** in top-right corner
- **Order status** in uppercase
- **Arrival time** with green highlighting
- **Progress timeline** with vehicle, restaurant, and home icons
- **Vehicle position indicator** with descriptive text

### Dynamic Colors
- **Vehicle icon**: Changes color based on current stage
- **Restaurant icon**: Green when active, gray when completed
- **Home icon**: Gray → Orange → Green as delivery progresses
- **Progress dots**: Fill based on completed stages

### Dynamic Island Views
- **Compact**: Vehicle icon + arrival time
- **Minimal**: Vehicle icon only
- **Expanded**: Full order details with progress indicators

## 🔧 Technical Implementation

### Native Module (iOS)
- `FoodDeliveryModule.swift`: Core Live Activity management
- `FoodDeliveryLiveActivity.swift`: Widget UI implementation
- `FoodDeliveryModuleHeader.m`: React Native bridge

### React Native App
- **Permission checking** with visual feedback
- **Stage management** with color-coded indicators
- **Activity tracking** with count display
- **Error handling** with user-friendly alerts

### Key Methods
- `checkLiveActivityPermission()`: Check if Live Activities are enabled
- `startActivity()`: Begin food delivery tracking
- `updateActivity()`: Update order status and progress
- `endActivity()`: Complete delivery and dismiss Live Activity
- `getActivityCount()`: Get number of active activities

## 📱 Screenshots

The app provides a comprehensive food delivery tracking experience with:
- Real-time vehicle movement visualization
- Professional Zomato-style UI
- Smart permission handling
- Complete order flow management

## 🛠️ Troubleshooting

### Live Activities Not Working
1. Ensure iOS 16.1+ is installed
2. Enable Live Activities in Settings
3. Check app permissions
4. Restart the app

### Build Issues
1. Clean build: `cd ios && xcodebuild clean`
2. Reinstall pods: `pod install`
3. Clear React Native cache: `npx react-native start --reset-cache`

## 📄 License

This project is for educational purposes and demonstrates Live Activities implementation in React Native iOS apps.
