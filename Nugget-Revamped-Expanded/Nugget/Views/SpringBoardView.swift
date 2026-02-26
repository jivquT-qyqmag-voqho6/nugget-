// SpringBoardView.swift
// Tender - Nugget Mobile Revamped (Expanded)
// Massively expanded SpringBoard tweaks

import SwiftUI

struct SpringBoardView: View {
    @EnvironmentObject var sbManager: SpringBoardManager
    @State private var showDangerZone = false
    
    var body: some View {
        List {
            
            // MARK: Lock Screen
            Section {
                SBToggleRow(
                    icon: "lock.fill",
                    iconColor: .blue,
                    title: "Disable Lock After Respring",
                    subtitle: "Stay unlocked after SpringBoard restarts",
                    binding: $sbManager.disableLockAfterRespring
                )
                SBToggleRow(
                    icon: "rectangle.and.text.magnifyingglass",
                    iconColor: .green,
                    title: "Lock Screen Footnote",
                    subtitle: "Show custom text on the lock screen",
                    binding: $sbManager.lockScreenFootnoteEnabled
                )
                if sbManager.lockScreenFootnoteEnabled {
                    HStack {
                        Image(systemName: "text.quote")
                            .foregroundColor(.secondary)
                        TextField("Footnote Text", text: $sbManager.lockScreenFootnoteText)
                            .textFieldStyle(.roundedBorder)
                    }
                    .padding(.leading, 8)
                }
                SBToggleRow(
                    icon: "lightbulb.fill",
                    iconColor: .yellow,
                    title: "Disable Screen Dimming While Charging",
                    subtitle: "Screen stays bright while plugged in",
                    binding: $sbManager.disableChargingDimming
                )
                SBToggleRow(
                    icon: "camera.fill",
                    iconColor: .orange,
                    title: "Disable Camera Prelaunch on Swipe",
                    subtitle: "Prevent camera preloading when swiping left",
                    binding: $sbManager.disableCameraPrelaunch
                )
                SBToggleRow(
                    icon: "clock.fill",
                    iconColor: .cyan,
                    title: "Custom Lock Screen Clock",
                    subtitle: "Customize the lock screen clock display",
                    binding: $sbManager.customLockClock
                )
                if sbManager.customLockClock {
                    Picker("Clock Style", selection: $sbManager.lockClockStyle) {
                        Text("Analog").tag(0)
                        Text("Digital").tag(1)
                        Text("Word Clock").tag(2)
                        Text("Minimal").tag(3)
                    }
                    .pickerStyle(.menu)
                    .padding(.leading, 44)
                }
                SBToggleRow(
                    icon: "bell.badge.fill",
                    iconColor: .red,
                    title: "Disable Notification Center Blur",
                    subtitle: "Remove the blur effect in Notification Center",
                    binding: $sbManager.disableNCBlur
                )
                SBToggleRow(
                    icon: "moon.fill",
                    iconColor: .indigo,
                    title: "Disable Dimming Before Lock",
                    subtitle: "Skip the dim animation before auto-lock",
                    binding: $sbManager.disableDimmingBeforeLock
                )
            } header: {
                Label("Lock Screen", systemImage: "lock.display")
            }
            
            // MARK: Home Screen & SpringBoard
            Section {
                SBToggleRow(
                    icon: "rectangle.grid.3x2.fill",
                    iconColor: .blue,
                    title: "Disable Breadcrumbs",
                    subtitle: "Remove the app back button in the top left",
                    binding: $sbManager.disableBreadcrumbs
                )
                SBToggleRow(
                    icon: "appclip",
                    iconColor: .green,
                    title: "Suppress App Shortcut Truncation",
                    subtitle: "Prevent app names from being cut off",
                    binding: $sbManager.suppressShortcutTruncation
                )
                SBToggleRow(
                    icon: "rectangle.portrait.and.arrow.right.fill",
                    iconColor: .purple,
                    title: "Enable AirPlay for Stage Manager",
                    subtitle: "AirPlay support inside Stage Manager windows",
                    binding: $sbManager.stageManagerAirPlay
                )
                SBToggleRow(
                    icon: "grid.circle.fill",
                    iconColor: .cyan,
                    title: "Disable App Library Auto-Open",
                    subtitle: "Disable App Library opening on last page swipe",
                    binding: $sbManager.disableAppLibraryAuto
                )
                SBToggleRow(
                    icon: "arrow.up.left.and.arrow.down.right.circle.fill",
                    iconColor: .orange,
                    title: "Disable Home Bar Gesture Hint",
                    subtitle: "Remove the home gesture indicator animation",
                    binding: $sbManager.disableHomeBarHint
                )
                SBToggleRow(
                    icon: "square.grid.4x3.fill",
                    iconColor: .mint,
                    title: "Increase Icon Grid Size",
                    subtitle: "Show more icons on screen (6x6 layout)",
                    binding: $sbManager.largerIconGrid
                )
                SBToggleRow(
                    icon: "textformat.size",
                    iconColor: .teal,
                    title: "Hide App Name Labels",
                    subtitle: "Remove icon labels on the Home Screen",
                    binding: $sbManager.hideAppLabels
                )
                SBToggleRow(
                    icon: "badge.plus.radiowaves.right",
                    iconColor: .red,
                    title: "Hide Notification Badges",
                    subtitle: "Remove the red badge count on app icons",
                    binding: $sbManager.hideNotificationBadges
                )
                
            } header: {
                Label("Home Screen", systemImage: "square.grid.3x3.fill")
            }
            
            // MARK: Control Center
            Section {
                SBToggleRow(
                    icon: "switch.2",
                    iconColor: .blue,
                    title: "Disable CC Presentation Gesture",
                    subtitle: "Prevent Control Center from opening via swipe",
                    binding: $sbManager.disableCCGesture
                )
                SBToggleRow(
                    icon: "slider.vertical.3",
                    iconColor: .indigo,
                    title: "Enable More CC Modules",
                    subtitle: "Show additional hidden Control Center modules",
                    binding: $sbManager.moreCCModules
                )
                SBToggleRow(
                    icon: "flashlight.off.fill",
                    iconColor: .yellow,
                    title: "Flashlight in Control Center",
                    subtitle: "Always show flashlight toggle in Control Center",
                    binding: $sbManager.flashlightCC
                )
                SBToggleRow(
                    icon: "rectangle.portrait.topthird.inset.filled",
                    iconColor: .orange,
                    title: "CC Blur Background",
                    subtitle: "Add blur effect to Control Center background",
                    binding: $sbManager.ccBlurBackground
                )
            } header: {
                Label("Control Center", systemImage: "switch.2")
            }
            
            // MARK: Notifications & Alerts
            Section {
                SBToggleRow(
                    icon: "simcard.fill",
                    iconColor: .red,
                    title: "Suppress No SIM Alert",
                    subtitle: "Hide the 'No SIM Card' notification",
                    binding: $sbManager.suppressNoSIM
                )
                SBToggleRow(
                    icon: "battery.25",
                    iconColor: .orange,
                    title: "Disable Low Battery Alerts",
                    subtitle: "Suppress low battery popup notifications",
                    binding: $sbManager.disableLowBatteryAlerts
                )
                SBToggleRow(
                    icon: "bell.slash.fill",
                    iconColor: .gray,
                    title: "Disable Update Available Alerts",
                    subtitle: "Suppress iOS update notification banners",
                    binding: $sbManager.disableUpdateAlerts
                )
                SBToggleRow(
                    icon: "location.slash.fill",
                    iconColor: .purple,
                    title: "Suppress Location Warning",
                    subtitle: "Disable location services warnings",
                    binding: $sbManager.suppressLocationWarning
                )
                SBToggleRow(
                    icon: "icloud.slash.fill",
                    iconColor: .blue,
                    title: "Suppress iCloud Storage Alerts",
                    subtitle: "Hide iCloud storage full warnings",
                    binding: $sbManager.suppressiCloudAlerts
                )
            } header: {
                Label("Notifications & Alerts", systemImage: "bell.fill")
            }
            
            // MARK: Sensors
            Section {
                SBToggleRow(
                    icon: "sensor.tag.radiowaves.forward.fill",
                    iconColor: .red,
                    title: "Disable Proximity Sensor",
                    subtitle: "Prevent display from turning off during calls",
                    binding: $sbManager.disableProximitySensor
                )
                SBToggleRow(
                    icon: "rotate.3d",
                    iconColor: .blue,
                    title: "Disable Auto-Rotate",
                    subtitle: "Lock orientation to portrait permanently",
                    binding: $sbManager.disableAutoRotate
                )
                SBToggleRow(
                    icon: "move.3d",
                    iconColor: .cyan,
                    title: "Disable Motion Calibration",
                    subtitle: "Skip compass and gyroscope calibration alerts",
                    binding: $sbManager.disableMotionCalibration
                )
            } header: {
                Label("Sensors & Motion", systemImage: "gyroscope")
            }
            
            // MARK: Sounds & Haptics
            Section {
                SBToggleRow(
                    icon: "speaker.wave.1.fill",
                    iconColor: .blue,
                    title: "Play Sound on Device Wake",
                    subtitle: "Audible sound when screen turns on",
                    binding: $sbManager.soundOnWake
                )
                SBToggleRow(
                    icon: "hand.raised.fill",
                    iconColor: .orange,
                    title: "Haptic on Raise-to-Wake",
                    subtitle: "Vibrate when raising device to wake screen",
                    binding: $sbManager.vibrateOnRaiseToWake
                )
                SBToggleRow(
                    icon: "keyboard.fill",
                    iconColor: .gray,
                    title: "Keyboard Clicks",
                    subtitle: "Force-enable keyboard click sounds",
                    binding: $sbManager.keyboardClicks
                )
                SBToggleRow(
                    icon: "lock.open.fill",
                    iconColor: .green,
                    title: "Unlock Sound",
                    subtitle: "Play classic unlock sound when unlocking",
                    binding: $sbManager.unlockSound
                )
            } header: {
                Label("Sounds & Haptics", systemImage: "speaker.wave.2.fill")
            }
            
            // MARK: Status Bar
            Section {
                SBToggleRow(
                    icon: "info.circle.fill",
                    iconColor: .blue,
                    title: "Enable Status Bar Demo Mode",
                    subtitle: "Show a clean 9:41 status bar for screenshots",
                    binding: $sbManager.statusBarDemoMode
                )
                SBToggleRow(
                    icon: "number.circle.fill",
                    iconColor: .green,
                    title: "Show Build Version",
                    subtitle: "Display iOS build number in status bar",
                    binding: $sbManager.showBuildVersion
                )
            } header: {
                Label("Status Bar", systemImage: "iphone.gen3")
            }
            
            // MARK: Respring
            Section {
                SBToggleRow(
                    icon: "arrow.triangle.2.circlepath.circle.fill",
                    iconColor: .indigo,
                    title: "Hide Respring Icon",
                    subtitle: "Remove the SpringBoard respring indicator",
                    binding: $sbManager.hideRespringIcon
                )
                SBToggleRow(
                    icon: "checkmark.seal.fill",
                    iconColor: .green,
                    title: "Respring Confirmation Toast",
                    subtitle: "Show a success toast when tweaks are applied",
                    binding: $sbManager.showRespringToast
                )
                SBToggleRow(
                    icon: "clock.badge.checkmark.fill",
                    iconColor: .cyan,
                    title: "Faster Respring Animation",
                    subtitle: "Speed up SpringBoard restart animation",
                    binding: $sbManager.fasterRespringAnim
                )
            } header: {
                Label("Respring", systemImage: "arrow.triangle.2.circlepath")
            }
            
            // MARK: Danger Zone
            Section {
                Button {
                    withAnimation { showDangerZone.toggle() }
                } label: {
                    Label(
                        showDangerZone ? "Hide Danger Zone" : "Show Danger Zone",
                        systemImage: showDangerZone ? "exclamationmark.shield.fill" : "exclamationmark.shield"
                    )
                    .foregroundColor(.red)
                }
                
                if showDangerZone {
                    DangerTweak(
                        icon: "lock.open.rotation",
                        title: "Disable Locking PERMANENTLY",
                        subtitle: "⚠️ Device will NEVER lock. Requires revert to undo.",
                        binding: $sbManager.disableLockingPermanently
                    )
                    DangerTweak(
                        icon: "arrow.left.and.right.righttriangle.left.righttriangle.right.fill",
                        title: "Force Right-to-Left Layout",
                        subtitle: "⚠️ Reverses the entire UI layout direction",
                        binding: $sbManager.forceRTL
                    )
                    DangerTweak(
                        icon: "hand.point.up.left.fill",
                        title: "Show Touches with Debug Info",
                        subtitle: "Overlay touch indicators and coordinates on screen",
                        binding: $sbManager.showTouchDebug
                    )
                    DangerTweak(
                        icon: "square.dashed",
                        title: "Show Redrawn Regions",
                        subtitle: "Flash display regions when they are redrawn",
                        binding: $sbManager.showRedrawRegions
                    )
                }
            } header: {
                Label("Danger Zone", systemImage: "exclamationmark.triangle.fill")
                    .foregroundColor(.red)
            } footer: {
                Text("These tweaks can cause permanent changes that are hard to revert. Proceed with extreme caution.")
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("SpringBoard")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Supporting Views

struct SBToggleRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var binding: Bool
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconColor)
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 32, height: 32)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.body)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            Spacer()
            Toggle("", isOn: $binding).labelsHidden()
        }
        .padding(.vertical, 2)
    }
}

struct DangerTweak: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var binding: Bool
    @State private var showConfirm = false
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.red)
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 32, height: 32)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                    .foregroundColor(.red)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
            }
            Spacer()
            Toggle("", isOn: Binding(
                get: { binding },
                set: { newVal in
                    if newVal { showConfirm = true }
                    else { binding = false }
                }
            ))
            .labelsHidden()
            .tint(.red)
        }
        .padding(.vertical, 2)
        .alert("Are you sure?", isPresented: $showConfirm) {
            Button("Enable", role: .destructive) { binding = true }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This is a potentially dangerous tweak. Make sure you have a backup.")
        }
    }
}
