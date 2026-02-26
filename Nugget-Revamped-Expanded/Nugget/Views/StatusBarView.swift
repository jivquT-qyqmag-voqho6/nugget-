// StatusBarView.swift
// Tender - Nugget Mobile Revamped (Expanded)
// Massively expanded status bar tweaks

import SwiftUI

// MARK: - Status Bar Manager Keys

struct SBStatusBarKeys {
    // Carrier & Network Display
    static let carrierText       = "carrier-text"
    static let serviceBadge      = "service-badge"
    static let networkType       = "network-type"
    static let signalStrength    = "signal-strength"
    static let numericWifi       = "numeric-wifi-signal"
    static let numericCellular   = "numeric-cellular-signal"
    
    // Text Labels
    static let breadcrumbText    = "breadcrumb-text"
    static let batteryDetailText = "battery-detail-text"
    static let clockText         = "clock-text"
    static let dateText          = "date-text"
    
    // Visibility & Layout
    static let iconCapacity      = "icon-capacity"
    static let hideTime          = "hide-time"
    static let hideDate          = "hide-date"
    static let hideBattery       = "hide-battery"
    static let hideWifi          = "hide-wifi"
    static let hideCellular      = "hide-cellular"
    static let hideLocation      = "hide-location"
    static let hideBluetooth     = "hide-bluetooth"
    static let hideAlarm         = "hide-alarm"
    static let hideAirplane      = "hide-airplane"
    static let hideVPN           = "hide-vpn"
    static let hideCarPlay       = "hide-carplay"
    static let hideFocus         = "hide-focus"
}

struct StatusBarView: View {
    @EnvironmentObject var sbManager: StatusBarManager
    @State private var showCarrierPicker = false
    @State private var showNetworkTypePicker = false
    @State private var selectedSignalStrength = 3
    @State private var selectedIconCapacity = 8
    
    let networkTypes = ["No Service", "WiFi", "3G", "4G", "LTE", "LTE+", "5G", "5G+", "5G UC", "5G UW"]
    let signalOptions = [0, 1, 2, 3, 4, 5]
    
    var body: some View {
        List {
            
            // MARK: Preview Banner
            Section {
                StatusBarPreview(manager: sbManager)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.black)
                    .cornerRadius(12)
            } header: {
                Label("Live Preview", systemImage: "eye.fill")
            }
            
            // MARK: Carrier & Network
            Section {
                HStack {
                    SBFieldIcon(icon: "antenna.radiowaves.left.and.right", color: .blue)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Carrier Text")
                            .font(.body)
                        TextField("e.g. Carrier Name", text: $sbManager.carrierText)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "plus.circle.fill", color: .green)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Service Badge")
                            .font(.body)
                        TextField("e.g. VIP", text: $sbManager.serviceBadge)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "network", color: .indigo)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Network Type")
                            .font(.body)
                        Picker("", selection: $sbManager.networkType) {
                            ForEach(networkTypes, id: \.self) { type in
                                Text(type).tag(type)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "cellularbars.fill", color: .green)
                    VStack(alignment: .leading) {
                        Text("Signal Strength")
                            .font(.body)
                        Picker("", selection: $sbManager.signalStrength) {
                            ForEach(0..<6) { bars in
                                Text("\(bars) bar\(bars == 1 ? "" : "s")").tag(bars)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                }
                
                SBToggleField(
                    icon: "number.circle.fill",
                    color: .cyan,
                    title: "Numeric Wi-Fi Signal",
                    subtitle: "Show signal as dBm number",
                    binding: $sbManager.numericWifi
                )
                
                SBToggleField(
                    icon: "number.circle",
                    color: .blue,
                    title: "Numeric Cellular Signal",
                    subtitle: "Show cellular signal as dBm number",
                    binding: $sbManager.numericCellular
                )
                
            } header: {
                Label("Carrier & Network", systemImage: "antenna.radiowaves.left.and.right")
            }
            
            // MARK: Text Labels
            Section {
                HStack {
                    SBFieldIcon(icon: "arrow.left.to.line", color: .orange)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Breadcrumb Text")
                            .font(.body)
                        TextField("Back button text", text: $sbManager.breadcrumbText)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "battery.75percent", color: .green)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Battery Detail Text")
                            .font(.body)
                        TextField("e.g. 100%", text: $sbManager.batteryDetailText)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "clock", color: .blue)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Status Bar Time Text")
                            .font(.body)
                        TextField("e.g. 9:41", text: $sbManager.clockText)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "calendar", color: .red)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Date Text")
                            .font(.body)
                        TextField("e.g. Mon, Jan 9", text: $sbManager.dateText)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    SBFieldIcon(icon: "info.circle.fill", color: .purple)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Device Name Override")
                            .font(.body)
                        TextField("Override device name display", text: $sbManager.deviceNameOverride)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
            } header: {
                Label("Text Labels", systemImage: "textformat")
            }
            
            // MARK: Icon Capacity
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        SBFieldIcon(icon: "square.grid.3x1.fill.below.line.grid.1x2", color: .teal)
                        Text("Icon Capacity: \(sbManager.iconCapacity)")
                        Spacer()
                    }
                    Slider(
                        value: Binding(
                            get: { Double(sbManager.iconCapacity) },
                            set: { sbManager.iconCapacity = Int($0) }
                        ),
                        in: 1...20, step: 1
                    )
                    .tint(.teal)
                    Text("Controls max number of icons visible in the status bar")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } header: {
                Label("Icon Capacity", systemImage: "square.grid.3x1.fill")
            }
            
            // MARK: Hide Indicators
            Section {
                SBToggleField(
                    icon: "clock", color: .blue,
                    title: "Hide Time", subtitle: "Remove clock from status bar",
                    binding: $sbManager.hideTime
                )
                SBToggleField(
                    icon: "calendar", color: .red,
                    title: "Hide Date", subtitle: "Remove date display",
                    binding: $sbManager.hideDate
                )
                SBToggleField(
                    icon: "battery.100", color: .green,
                    title: "Hide Battery", subtitle: "Remove battery indicator",
                    binding: $sbManager.hideBattery
                )
                SBToggleField(
                    icon: "wifi", color: .blue,
                    title: "Hide Wi-Fi Icon", subtitle: "Remove Wi-Fi indicator",
                    binding: $sbManager.hideWifi
                )
                SBToggleField(
                    icon: "cellularbars", color: .green,
                    title: "Hide Cellular Bars", subtitle: "Remove cellular signal bars",
                    binding: $sbManager.hideCellular
                )
                SBToggleField(
                    icon: "location.fill", color: .blue,
                    title: "Hide Location Arrow", subtitle: "Remove location services indicator",
                    binding: $sbManager.hideLocation
                )
                SBToggleField(
                    icon: "bluetooth", color: .blue,
                    title: "Hide Bluetooth", subtitle: "Remove Bluetooth status icon",
                    binding: $sbManager.hideBluetooth
                )
                SBToggleField(
                    icon: "alarm.fill", color: .orange,
                    title: "Hide Alarm Bell", subtitle: "Remove alarm clock indicator",
                    binding: $sbManager.hideAlarm
                )
                SBToggleField(
                    icon: "airplane", color: .gray,
                    title: "Hide Airplane Mode", subtitle: "Remove airplane mode indicator",
                    binding: $sbManager.hideAirplane
                )
                SBToggleField(
                    icon: "network.badge.shield.half.filled", color: .blue,
                    title: "Hide VPN Icon", subtitle: "Remove VPN connection indicator",
                    binding: $sbManager.hideVPN
                )
                SBToggleField(
                    icon: "car.fill", color: .teal,
                    title: "Hide CarPlay Icon", subtitle: "Remove CarPlay status indicator",
                    binding: $sbManager.hideCarPlay
                )
                SBToggleField(
                    icon: "moon.fill", color: .indigo,
                    title: "Hide Focus Mode", subtitle: "Remove Focus/Do Not Disturb icon",
                    binding: $sbManager.hideFocus
                )
                SBToggleField(
                    icon: "lock.rotation", color: .gray,
                    title: "Hide Rotation Lock", subtitle: "Remove portrait orientation lock icon",
                    binding: $sbManager.hideRotationLock
                )
                SBToggleField(
                    icon: "camera.fill", color: .yellow,
                    title: "Hide Camera/Mic Indicator", subtitle: "Remove orange/green privacy dots",
                    binding: $sbManager.hideCamMicIndicator
                )
                
            } header: {
                Label("Hide Indicators", systemImage: "eye.slash.fill")
            } footer: {
                Text("Hiding indicators doesn't disable the underlying features, just their display.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            // MARK: Status Bar Style
            Section {
                SBToggleField(
                    icon: "moon.stars.fill", color: .black,
                    title: "Force Dark Status Bar",
                    subtitle: "Always use white text in status bar",
                    binding: $sbManager.forceDarkStatusBar
                )
                SBToggleField(
                    icon: "sun.min.fill", color: .yellow,
                    title: "Force Light Status Bar",
                    subtitle: "Always use black text in status bar",
                    binding: $sbManager.forceLightStatusBar
                )
                SBToggleField(
                    icon: "textformat.size.smaller", color: .blue,
                    title: "Compact Status Bar",
                    subtitle: "Use smaller text and icons in the status bar",
                    binding: $sbManager.compactStatusBar
                )
            } header: {
                Label("Style", systemImage: "paintpalette.fill")
            }
            
            // MARK: Reset
            Section {
                Button(role: .destructive) {
                    sbManager.resetAll()
                } label: {
                    Label("Reset All Status Bar Tweaks", systemImage: "arrow.counterclockwise")
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Status Bar")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Live Preview

struct StatusBarPreview: View {
    @ObservedObject var manager: StatusBarManager
    
    var body: some View {
        HStack {
            Text(manager.clockText.isEmpty ? "9:41" : manager.clockText)
                .foregroundColor(.white)
                .font(.system(size: 15, weight: .semibold))
            Spacer()
            HStack(spacing: 6) {
                if !manager.hideCellular {
                    Text(manager.networkType.isEmpty ? "LTE" : manager.networkType)
                        .foregroundColor(.white)
                        .font(.caption)
                }
                if !manager.hideBattery {
                    Image(systemName: "battery.100")
                        .foregroundColor(.white)
                }
            }
        }
    }
}

// MARK: - Supporting Views

struct SBFieldIcon: View {
    let icon: String
    let color: Color
    var body: some View {
        Image(systemName: icon)
            .font(.system(size: 16, weight: .semibold))
            .foregroundColor(color)
            .frame(width: 28)
    }
}

struct SBToggleField: View {
    let icon: String
    let color: Color
    let title: String
    let subtitle: String
    @Binding var binding: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            SBFieldIcon(icon: icon, color: color)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.body)
                Text(subtitle).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Toggle("", isOn: $binding).labelsHidden()
        }
        .padding(.vertical, 2)
    }
}
