import { StyleSheet, Text, View, TouchableOpacity, Alert, ScrollView, SafeAreaView } from 'react-native'
import React, { useState, useEffect } from 'react'
import { NativeModules } from 'react-native'

const { FoodDelivery } = NativeModules

const App = () => {
  const [orderStage, setOrderStage] = useState('idle')
  const [activityCount, setActivityCount] = useState(0)
  const [permissionGranted, setPermissionGranted] = useState(false)

  useEffect(() => {
    checkActivityCount()
    checkPermission()
  }, [])

  const checkPermission = () => {
    try {
      FoodDelivery.checkLiveActivityPermission((error: any, hasPermission: boolean) => {
        if (error) {
          console.log('Error checking permission:', error)
          setPermissionGranted(false)
          return
        }
        
        console.log('hasPermission', hasPermission)
        const isEnabled = Boolean(hasPermission)
        setPermissionGranted(isEnabled)
        if (!isEnabled) {
          Alert.alert(
            'Live Activities Disabled',
            'Please enable Live Activities in Settings > Privacy & Security > Live Activities to use this feature.',
            [{ text: 'OK' }]
          )
        }
      })
    } catch (error) {
      console.log('Error checking permission:', error)
      setPermissionGranted(false)
    }
  }

  const checkActivityCount = () => {
    try {
      FoodDelivery.getActivityCount((error: any, count: number) => {
        if (error) {
          console.log('Error checking activity count:', error)
          setActivityCount(0)
          return
        }
        
        setActivityCount(Number(count) || 0)
      })
    } catch (error) {
      console.log('Error checking activity count:', error)
      setActivityCount(0)
    }
  }

  const startFoodDelivery = () => {
    if (!permissionGranted) {
      Alert.alert('Permission Required', 'Please enable Live Activities in Settings to start food delivery tracking.')
      return
    }

    try {
      FoodDelivery.startActivity()
      setOrderStage('preparing')
      Alert.alert('Success', 'Food delivery activity started! Driver is heading to restaurant.')
      setTimeout(checkActivityCount, 1000)
    } catch (error) {
      Alert.alert('Error', `Failed to start FoodDelivery: ${error}`)
    }
  }

  const updateToOnTheWay = () => {
    try {
      FoodDelivery.updateActivity('Order #12345', '15 mins', 'ON THE WAY')
      setOrderStage('onTheWay')
      Alert.alert('Updated', 'Driver picked up your order and is heading to you!')
    } catch (error) {
      Alert.alert('Error', `Failed to update order: ${error}`)
    }
  }

  const updateToDriverArrived = () => {
    try {
      FoodDelivery.updateActivity('Order #12345', '0 mins', 'DRIVER ARRIVED')
      setOrderStage('driverArrived')
      Alert.alert('Updated', 'Driver has arrived at your location!')
    } catch (error) {
      Alert.alert('Error', `Failed to update order: ${error}`)
    }
  }

  const updateToNearby = () => {
    try {
      FoodDelivery.updateActivity('Order #12345', '5 mins', 'NEARBY')
      setOrderStage('nearby')
      Alert.alert('Updated', 'Driver is nearby! They will arrive shortly.')
    } catch (error) {
      Alert.alert('Error', `Failed to update order: ${error}`)
    }
  }

  const endFoodDelivery = () => {
    try {
      FoodDelivery.endActivity()
      setOrderStage('delivered')
      Alert.alert('Success', 'Order delivered! Activity ended.')
      setTimeout(checkActivityCount, 1000)
    } catch (error) {
      Alert.alert('Error', `Failed to end FoodDelivery: ${error}`)
    }
  }

  const resetOrder = () => {
    setOrderStage('idle')
    Alert.alert('Reset', 'Order flow reset to idle state')
  }

  const getStageColor = (stage: string) => {
    switch (stage) {
      case 'preparing': return '#FF6B35' // Orange - Driver heading to restaurant
      case 'onTheWay': return '#4ECDC4' // Blue - Driver heading to user
      case 'driverArrived': return '#28a745' // Green - Driver arrived
      case 'nearby': return '#45B7D1' // Light blue - Driver nearby
      case 'delivered': return '#96CEB4' // Green - Delivered
      default: return '#6C757D'
    }
  }

  const getStageIcon = (stage: string) => {
    switch (stage) {
      case 'preparing': return '🚗'
      case 'onTheWay': return '🛵'
      case 'driverArrived': return '🏠'
      case 'nearby': return '📍'
      case 'delivered': return '✅'
      default: return '📋'
    }
  }

  const getStageDescription = (stage: string) => {
    switch (stage) {
      case 'preparing': return 'Driver heading to restaurant'
      case 'onTheWay': return 'Driver heading to you'
      case 'driverArrived': return 'Driver arrived at your location'
      case 'nearby': return 'Driver is nearby'
      case 'delivered': return 'Order delivered'
      default: return 'Ready to start'
    }
  }

  return (
    <SafeAreaView style={{flex: 1}}>
      <ScrollView style={styles.container}>
        <View style={styles.header}>
          <Text style={styles.title}>🍕 Food Delivery Live Activity</Text>
          <Text style={styles.subtitle}>La Pino'z Pizza - Order #12345</Text>
        </View>

        <View style={styles.statusCard}>
          <Text style={styles.statusTitle}>Current Status</Text>
          <View
            style={[
              styles.stageIndicator,
              {backgroundColor: getStageColor(orderStage)},
            ]}>
            <Text style={styles.stageIcon}>{getStageIcon(orderStage)}</Text>
            <Text style={styles.stageText}>
              {orderStage === 'idle' && 'Ready to Start'}
              {orderStage === 'preparing' && 'Driver heading to restaurant'}
              {orderStage === 'onTheWay' && 'Driver heading to you'}
              {orderStage === 'driverArrived' && 'Driver arrived at your location'}
              {orderStage === 'nearby' && 'Driver is nearby'}
              {orderStage === 'delivered' && 'Order delivered'}
            </Text>
          </View>
          <Text style={styles.stageDescription}>{getStageDescription(orderStage)}</Text>
          <Text style={styles.activityCount}>
            Active Activities: {activityCount}
          </Text>
          <View style={styles.permissionStatus}>
            <Text style={[styles.permissionText, { color: permissionGranted ? '#28a745' : '#dc3545' }]}>
              {permissionGranted ? '✅ Live Activities Enabled' : '❌ Live Activities Disabled'}
            </Text>
          </View>
        </View>

        <View style={styles.controls}>
          <Text style={styles.sectionTitle}>Order Flow Controls</Text>

          {orderStage === 'idle' && (
            <TouchableOpacity 
              style={[styles.button, !permissionGranted && styles.disabledButton]} 
              onPress={startFoodDelivery}
              disabled={!permissionGranted}
            >
              <Text style={styles.buttonText}>🚀 Start Food Delivery</Text>
            </TouchableOpacity>
          )}

          {orderStage === 'preparing' && (
            <TouchableOpacity style={styles.button} onPress={updateToOnTheWay}>
              <Text style={styles.buttonText}>🛵 Driver picked up order</Text>
            </TouchableOpacity>
          )}

          {orderStage === 'onTheWay' && (
            <TouchableOpacity style={styles.button} onPress={updateToDriverArrived}>
              <Text style={styles.buttonText}>🏠 Driver arrived at location</Text>
            </TouchableOpacity>
          )}

          {orderStage === 'driverArrived' && (
            <TouchableOpacity style={styles.button} onPress={updateToNearby}>
              <Text style={styles.buttonText}>📍 Driver is nearby</Text>
            </TouchableOpacity>
          )}

          {orderStage === 'nearby' && (
            <TouchableOpacity style={styles.button} onPress={endFoodDelivery}>
              <Text style={styles.buttonText}>✅ Deliver Order</Text>
            </TouchableOpacity>
          )}

          {orderStage === 'delivered' && (
            <TouchableOpacity style={styles.button} onPress={resetOrder}>
              <Text style={styles.buttonText}>🔄 Reset Order</Text>
            </TouchableOpacity>
          )}

          <TouchableOpacity
            style={[styles.button, styles.secondaryButton]}
            onPress={checkActivityCount}>
            <Text style={styles.buttonText}>📊 Check Activity Count</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={[styles.button, styles.secondaryButton]}
            onPress={checkPermission}>
            <Text style={styles.buttonText}>🔐 Check Permission</Text>
          </TouchableOpacity>
        </View>

        <View style={styles.info}>
          <Text style={styles.infoTitle}>How to Test:</Text>
          <Text style={styles.infoText}>
            1. Enable Live Activities in Settings
          </Text>
          <Text style={styles.infoText}>
            2. Start the food delivery activity
          </Text>
          <Text style={styles.infoText}>
            3. Progress through the order stages
          </Text>
          <Text style={styles.infoText}>
            4. Check your device's lock screen or Dynamic Island
          </Text>
          <Text style={styles.infoText}>
            5. End the activity when delivered
          </Text>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

export default App

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f8f9fa',
  },
  header: {
    backgroundColor: '#343a40',
    padding: 20,
    alignItems: 'center',
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    color: 'white',
    marginBottom: 8,
  },
  subtitle: {
    fontSize: 16,
    color: '#adb5bd',
  },
  statusCard: {
    backgroundColor: 'white',
    margin: 16,
    padding: 20,
    borderRadius: 12,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  statusTitle: {
    fontSize: 18,
    fontWeight: '600',
    marginBottom: 12,
    color: '#495057',
  },
  stageIndicator: {
    flexDirection: 'row',
    alignItems: 'center',
    padding: 16,
    borderRadius: 8,
    marginBottom: 8,
  },
  stageIcon: {
    fontSize: 24,
    marginRight: 12,
  },
  stageText: {
    fontSize: 16,
    fontWeight: '600',
    color: 'white',
    flex: 1,
  },
  stageDescription: {
    fontSize: 14,
    color: '#6c757d',
    marginBottom: 12,
    fontStyle: 'italic',
  },
  activityCount: {
    fontSize: 14,
    color: '#6c757d',
    textAlign: 'center',
    marginBottom: 8,
  },
  permissionStatus: {
    alignItems: 'center',
    paddingVertical: 8,
  },
  permissionText: {
    fontSize: 14,
    fontWeight: '600',
  },
  controls: {
    backgroundColor: 'white',
    margin: 16,
    padding: 20,
    borderRadius: 12,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  sectionTitle: {
    fontSize: 18,
    fontWeight: '600',
    marginBottom: 16,
    color: '#495057',
  },
  button: {
    backgroundColor: '#007AFF',
    paddingHorizontal: 20,
    paddingVertical: 12,
    borderRadius: 8,
    marginVertical: 8,
    alignItems: 'center',
  },
  disabledButton: {
    backgroundColor: '#6c757d',
    opacity: 0.6,
  },
  secondaryButton: {
    backgroundColor: '#6c757d',
  },
  buttonText: {
    color: 'white',
    fontSize: 16,
    fontWeight: '600',
  },
  info: {
    backgroundColor: 'white',
    margin: 16,
    padding: 20,
    borderRadius: 12,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  infoTitle: {
    fontSize: 16,
    fontWeight: '600',
    marginBottom: 12,
    color: '#495057',
  },
  infoText: {
    fontSize: 14,
    color: '#6c757d',
    marginBottom: 4,
  },
})