// DevicePresetsView.swift
// Tender - Nugget Mobile Revamped (Expanded)

import SwiftUI

// MARK: - Device Presets

let allPresets: [DevicePreset] = [
    DevicePreset(name: "iPhone 16 Pro Max", icon: "iphone.gen3", modelName: "iPhone 16 Pro Max", chipID: "0x8140", boardID: "0x62", hasDynamicIsland: true, hasActionButton: true, hasProRes: true, hasLidar: true, description: "Apple's top flagship with all premium features"),
    DevicePreset(name: "iPhone 16 Pro", icon: "iphone.gen3", modelName: "iPhone 16 Pro", chipID: "0x8140", boardID: "0x60", hasDynamicIsland: true, hasActionButton: true, hasProRes: true, hasLidar: true, description: "Pro flagship in a compact size"),
    DevicePreset(name: "iPhone 16 Plus", icon: "iphone.gen3", modelName: "iPhone 16 Plus", chipID: "0x8130", boardID: "0x52", hasDynamicIsland: true, hasActionButton: true, hasProRes: false, hasLidar: false, description: "Large display standard model"),
    DevicePreset(name: "iPhone 16", icon: "iphone.gen3", modelName: "iPhone 16", chipID: "0x8130", boardID: "0x50", hasDynamicIsland: true, hasActionButton: true, hasProRes: false, hasLidar: false, description: "Standard flagship with Dynamic Island"),
    DevicePreset(name: "iPhone 15 Pro Max", icon: "iphone.gen2", modelName: "iPhone 15 Pro Max", chipID: "0x8120", boardID: "0x62", hasDynamicIsland: true, hasActionButton: true, hasProRes: true, hasLidar: true, description: "Previous Pro Max with USB 3"),
    DevicePreset(name: "iPhone 15 Pro", icon: "iphone.gen2", modelName: "iPhone 15 Pro", chipID: "0x8120", boardID: "0x60", hasDynamicIsland: true, hasActionButton: true, hasProRes: true, hasLidar: true, description: "Previous gen Pro with titanium frame"),
    DevicePreset(name: "iPhone 15", icon: "iphone.gen2", modelName: "iPhone 15", chipID: "0x8112", boardID: "0x50", hasDynamicIsland: true, hasActionButton: false, hasProRes: false, hasLidar: false, description: "Standard with Dynamic Island, USB-C"),
    DevicePreset(name: "iPhone 14 Pro Max", icon: "iphone.gen2", modelName: "iPhone 14 Pro Max", chipID: "0x8112", boardID: "0x62", hasDynamicIsland: true, hasActionButton: false, hasProRes: true, hasLidar: true, description: "First iPhone with Dynamic Island"),
    DevicePreset(name: "iPhone 14 Pro", icon: "iphone.gen2", modelName: "iPhone 14 Pro", chipID: "0x8112", boardID: "0x60", hasDynamicIsland: true, hasActionButton: false, hasProRes: true, hasLidar: true, description: "Pro flagship with first Always-On Display"),
    DevicePreset(name: "iPhone 14 Plus", icon: "iphone.gen1", modelName: "iPhone 14 Plus", chipID: "0x8110", boardID: "0x52", hasDynamicIsland: false, hasActionButton: false, hasProRes: false, hasLidar: false, description: "Large screen standard model"),
    DevicePreset(name: "iPhone 14", icon: "iphone.gen1", modelName: "iPhone 14", chipID: "0x8110", boardID: "0x50", hasDynamicIsland: false, hasActionButton: false, hasProRes: false, hasLidar: false, description: "Standard iPhone 14 with notch"),
    DevicePreset(name: "iPhone SE (3rd Gen)", icon: "iphone.homebutton", modelName: "iPhone SE (3rd generation)", chipID: "0x8110", boardID: "0x72", hasDynamicIsland: false, hasActionButton: false, hasProRes: false, hasLidar: false, description: "Compact iPhone with Home button and Touch ID"),
    DevicePreset(name: "iPad Pro 13\" M4", icon: "ipad.landscape", modelName: "iPad Pro 13-inch (M4)", chipID: "0x8130", boardID: "0xAA", hasDynamicIsland: true, hasActionButton: false, hasProRes: true, hasLidar: true, description: "Most powerful iPad with OLED display"),
    DevicePreset(name: "iPad Pro 11\" M4", icon: "ipad", modelName: "iPad Pro 11-inch (M4)", chipID: "0x8130", boardID: "0xA8", hasDynamicIsland: true, hasActionButton: false, hasProRes: true, hasLidar: true, description: "Compact Pro iPad with M4 chip"),
    DevicePreset(name: "iPad Air M2", icon: "ipad.landscape", modelName: "iPad Air 13-inch (M2)", chipID: "0x8112", boardID: "0xA2", hasDynamicIsland: false, hasActionButton: false, hasProRes: false, hasLidar: false, description: "Affordable performance iPad"),
]

struct DevicePresetsView: View {
    @EnvironmentObject var mgManager: MobileGestaltManager
    @Environment(\.dismiss) var dismiss
    @State private var selectedPreset: DevicePreset?
    @State private var showApplyConfirm = false
    @State private var searchText = ""
    
    var filteredPresets: [DevicePreset] {
        if searchText.isEmpty { return allPresets }
        return allPresets.filter { $0.name.lowercased().contains(searchText.lowercased()) }
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 12) {
                        Image(systemName: "square.stack.3d.up.fill")
                            .font(.title2).foregroundColor(.purple)
                        VStack(alignment: .leading) {
                            Text("Device Presets")
                                .font(.headline)
                            Text("Apply all MobileGestalt tweaks for a specific device model at once.")
                                .font(.caption).foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
                
                ForEach(filteredPresets) { preset in
                    Button {
                        selectedPreset = preset
                        showApplyConfirm = true
                    } label: {
                        PresetRow(preset: preset)
                    }
                    .buttonStyle(.plain)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Presets")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search devices…")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .confirmationDialog(
                "Apply \(selectedPreset?.name ?? "") Preset?",
                isPresented: $showApplyConfirm,
                titleVisibility: .visible
            ) {
                Button("Apply Preset") {
                    if let preset = selectedPreset {
                        applyPreset(preset)
                        dismiss()
                    }
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This will configure MobileGestalt tweaks to match the selected device. Your current settings will be overwritten.")
            }
        }
    }
    
    func applyPreset(_ preset: DevicePreset) {
        mgManager.modelName = preset.modelName
        mgManager.dynamicIsland = preset.hasDynamicIsland
        mgManager.actionButton = preset.hasActionButton
        mgManager.appleProRes = preset.hasProRes
        mgManager.lidar = preset.hasLidar
    }
}

struct PresetRow: View {
    let preset: DevicePreset
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: preset.icon)
                .font(.title2)
                .foregroundColor(.primary)
                .frame(width: 36)
            VStack(alignment: .leading, spacing: 3) {
                Text(preset.name).font(.body.weight(.medium))
                Text(preset.description).font(.caption).foregroundColor(.secondary)
                HStack(spacing: 8) {
                    if preset.hasDynamicIsland {
                        FeatureBadge("Dynamic Island", color: .blue)
                    }
                    if preset.hasActionButton {
                        FeatureBadge("Action Button", color: .orange)
                    }
                    if preset.hasProRes {
                        FeatureBadge("ProRes", color: .purple)
                    }
                    if preset.hasLidar {
                        FeatureBadge("LiDAR", color: .green)
                    }
                }
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundColor(.tertiaryLabel)
        }
        .padding(.vertical, 4)
    }
}

struct FeatureBadge: View {
    let title: String
    let color: Color
    init(_ title: String, color: Color) {
        self.title = title
        self.color = color
    }
    var body: some View {
        Text(title)
            .font(.caption2).fontWeight(.semibold)
            .padding(.horizontal, 6).padding(.vertical, 2)
            .background(color.opacity(0.15))
            .foregroundColor(color)
            .clipShape(Capsule())
    }
}

// MARK: - Resolution Changer

struct ResolutionChangerView: View {
    @EnvironmentObject var mgManager: MobileGestaltManager
    
    let presets = [
        ("Default", "1170x2532"),
        ("iPhone 16 Pro (2556x1179)", "2556x1179"),
        ("iPhone 16 Pro Max (2796x1290)", "2796x1290"),
        ("iPad Pro 11\" (1668x2388)", "1668x2388"),
        ("iPad Pro 13\" (2048x2732)", "2048x2732"),
        ("1x Scale (Low Power)", "828x1792"),
        ("4K Simulation (3840x2160)", "3840x2160"),
        ("Square (1080x1080)", "1080x1080"),
    ]
    
    @State private var customWidth = ""
    @State private var customHeight = ""
    
    var body: some View {
        List {
            Section {
                Text("Changing the resolution affects how the display renders content. Incorrect values may cause display issues. Respring to apply.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Section {
                ForEach(presets, id: \.0) { preset in
                    Button {
                        mgManager.resolutionPreset = preset.1
                    } label: {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(preset.0).foregroundColor(.primary)
                                Text(preset.1).font(.caption).foregroundColor(.secondary)
                            }
                            Spacer()
                            if mgManager.resolutionPreset == preset.1 {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.accentColor)
                            }
                        }
                    }
                }
            } header: {
                Text("Presets")
            }
            
            Section {
                HStack {
                    TextField("Width (px)", text: $customWidth)
                        .keyboardType(.numberPad)
                    Text("×")
                    TextField("Height (px)", text: $customHeight)
                        .keyboardType(.numberPad)
                    Button("Set") {
                        if !customWidth.isEmpty && !customHeight.isEmpty {
                            mgManager.resolutionPreset = "\(customWidth)x\(customHeight)"
                        }
                    }
                    .buttonStyle(.bordered)
                    .tint(.blue)
                }
            } header: {
                Text("Custom Resolution")
            }
            
            Section {
                Button(role: .destructive) {
                    mgManager.resolutionPreset = nil
                } label: {
                    Label("Reset to Default", systemImage: "arrow.counterclockwise")
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Resolution")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Model Name Setter

struct ModelNameSetterView: View {
    @EnvironmentObject var mgManager: MobileGestaltManager
    @State private var customName = ""
    
    let suggestions = [
        "iPhone 16 Pro Max",
        "iPhone 16 Pro",
        "iPhone 16 Plus",
        "iPhone 16",
        "iPhone 15 Pro Max",
        "iPhone 15 Pro",
        "iPhone SE (3rd generation)",
        "iPad Pro (13-inch) (M4)",
        "Apple Vision Pro",
    ]
    
    var body: some View {
        List {
            Section {
                HStack {
                    Image(systemName: "iphone")
                        .foregroundColor(.blue)
                    TextField("Custom model name", text: $customName)
                    if !customName.isEmpty {
                        Button { customName = "" } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.secondary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                Button("Apply Custom Name") {
                    if !customName.isEmpty {
                        mgManager.modelName = customName
                    }
                }
                .disabled(customName.isEmpty)
            } header: {
                Text("Custom Model Name")
            } footer: {
                Text("This changes the device name shown in About > Model Name. Respring to apply.")
                    .font(.caption)
            }
            
            Section {
                ForEach(suggestions, id: \.self) { suggestion in
                    Button {
                        mgManager.modelName = suggestion
                        customName = suggestion
                    } label: {
                        HStack {
                            Text(suggestion).foregroundColor(.primary)
                            Spacer()
                            if mgManager.modelName == suggestion {
                                Image(systemName: "checkmark").foregroundColor(.accentColor)
                            }
                        }
                    }
                }
            } header: {
                Text("Quick Select")
            }
            
            Section {
                Button(role: .destructive) {
                    mgManager.modelName = nil
                    customName = ""
                } label: {
                    Label("Reset Model Name", systemImage: "arrow.counterclockwise")
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Model Name")
        .onAppear {
            customName = mgManager.modelName ?? ""
        }
    }
}

// MARK: - Custom MGA Keys View

struct CustomMGKeysView: View {
    @EnvironmentObject var mgManager: MobileGestaltManager
    @State private var newKey = ""
    @State private var newValue = ""
    @State private var showAddSheet = false
    @State private var showDeleteConfirm = false
    @State private var keyToDelete: String?
    
    var body: some View {
        List {
            Section {
                HStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.orange)
                    Text("Only use custom keys if you know exactly what you're doing. Wrong values can cause bootloops.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Section {
                if mgManager.customKeys.isEmpty {
                    Text("No custom keys set")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                } else {
                    ForEach(Array(mgManager.customKeys.keys.sorted()), id: \.self) { key in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(key)
                                .font(.system(.body, design: .monospaced))
                                .foregroundColor(.primary)
                            Text(mgManager.customKeys[key] ?? "")
                                .font(.system(.caption, design: .monospaced))
                                .foregroundColor(.secondary)
                        }
                        .swipeActions {
                            Button(role: .destructive) {
                                keyToDelete = key
                                showDeleteConfirm = true
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            } header: {
                Text("Custom Keys (\(mgManager.customKeys.count))")
            }
            
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "key.fill").foregroundColor(.orange)
                        TextField("MGA Key", text: $newKey)
                            .font(.system(.body, design: .monospaced))
                    }
                    HStack {
                        Image(systemName: "equal.circle.fill").foregroundColor(.blue)
                        TextField("Value", text: $newValue)
                            .font(.system(.body, design: .monospaced))
                    }
                    Button("Add Key") {
                        if !newKey.isEmpty {
                            mgManager.customKeys[newKey] = newValue
                            newKey = ""; newValue = ""
                        }
                    }
                    .disabled(newKey.isEmpty)
                    .buttonStyle(.bordered)
                    .tint(.blue)
                }
                .padding(.vertical, 4)
            } header: {
                Text("Add Custom Key")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Custom Keys")
        .alert("Delete Key?", isPresented: $showDeleteConfirm) {
            Button("Delete", role: .destructive) {
                if let key = keyToDelete {
                    mgManager.customKeys.removeValue(forKey: key)
                }
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}

// MARK: - Observable Managers (Stubs)

class MobileGestaltManager: ObservableObject {
    // Display
    @Published var dynamicIsland = false
    @Published var resolutionPreset: String? = nil
    @Published var proMotion = false
    @Published var alwaysOnDisplay = false
    @Published var trueTone = false
    @Published var displayZoom = false
    @Published var peakBrightness = false
    @Published var disableWallpaperParallax = false
    
    // Camera
    @Published var cameraButton = false
    @Published var appleProRes = false
    @Published var cinematicMode = false
    @Published var actionMode = false
    @Published var macroMode = false
    @Published var nightMode = false
    @Published var lidar = false
    
    // Audio
    @Published var bootChime = false
    @Published var spatialAudio = false
    @Published var losslessAudio = false
    @Published var dolbyAtmos = false
    
    // Hardware
    @Published var actionButton = false
    @Published var pencilSupport = false
    @Published var nfcEnabled = false
    @Published var uwb = false
    @Published var satellite = false
    @Published var collisionSOS = false
    @Published var threadRadio = false
    @Published var hapticsEnabled = false
    @Published var modelName: String? = nil
    
    // Network
    @Published var esim = false
    @Published var dualSim = false
    @Published var wifi6E = false
    @Published var wifi7 = false
    @Published var mmWave = false
    @Published var disableRegionRestrictions = false
    
    // iPad
    @Published var stageManager = false
    @Published var medusa = false
    @Published var iPadAppsOnPhone = false
    @Published var scribble = false
    @Published var sidecar = false
    
    // Security
    @Published var faceID = false
    @Published var touchID = false
    @Published var opticID = false
    @Published var applePay = false
    
    // AI
    @Published var appleIntelligence = false
    
    // Advanced
    @Published var appleInternalInstall = false
    @Published var internalStorage = false
    @Published var customKeys: [String: String] = [:]
    
    func resetAll() {
        dynamicIsland = false; resolutionPreset = nil; proMotion = false
        alwaysOnDisplay = false; trueTone = false; displayZoom = false
        cameraButton = false; appleProRes = false; cinematicMode = false
        bootChime = false; actionButton = false; stageManager = false
        medusa = false; iPadAppsOnPhone = false; appleIntelligence = false
        customKeys = [:]
    }
}

class SpringBoardManager: ObservableObject {
    @Published var disableLockAfterRespring = false
    @Published var lockScreenFootnoteEnabled = false
    @Published var lockScreenFootnoteText = ""
    @Published var disableChargingDimming = false
    @Published var disableCameraPrelaunch = false
    @Published var customLockClock = false
    @Published var lockClockStyle = 1
    @Published var disableNCBlur = false
    @Published var disableDimmingBeforeLock = false
    @Published var disableBreadcrumbs = false
    @Published var suppressShortcutTruncation = false
    @Published var stageManagerAirPlay = false
    @Published var disableAppLibraryAuto = false
    @Published var disableHomeBarHint = false
    @Published var largerIconGrid = false
    @Published var hideAppLabels = false
    @Published var hideNotificationBadges = false
    @Published var disableCCGesture = false
    @Published var moreCCModules = false
    @Published var flashlightCC = false
    @Published var ccBlurBackground = false
    @Published var suppressNoSIM = false
    @Published var disableLowBatteryAlerts = false
    @Published var disableUpdateAlerts = false
    @Published var suppressLocationWarning = false
    @Published var suppressiCloudAlerts = false
    @Published var disableProximitySensor = false
    @Published var disableAutoRotate = false
    @Published var disableMotionCalibration = false
    @Published var soundOnWake = false
    @Published var vibrateOnRaiseToWake = false
    @Published var keyboardClicks = false
    @Published var unlockSound = false
    @Published var statusBarDemoMode = false
    @Published var showBuildVersion = false
    @Published var hideRespringIcon = false
    @Published var showRespringToast = false
    @Published var fasterRespringAnim = false
    @Published var disableLockingPermanently = false
    @Published var forceRTL = false
    @Published var showTouchDebug = false
    @Published var showRedrawRegions = false
}

class StatusBarManager: ObservableObject {
    @Published var carrierText = ""
    @Published var serviceBadge = ""
    @Published var networkType = "LTE"
    @Published var signalStrength = 3
    @Published var numericWifi = false
    @Published var numericCellular = false
    @Published var breadcrumbText = ""
    @Published var batteryDetailText = ""
    @Published var clockText = ""
    @Published var dateText = ""
    @Published var deviceNameOverride = ""
    @Published var iconCapacity = 8
    @Published var hideTime = false
    @Published var hideDate = false
    @Published var hideBattery = false
    @Published var hideWifi = false
    @Published var hideCellular = false
    @Published var hideLocation = false
    @Published var hideBluetooth = false
    @Published var hideAlarm = false
    @Published var hideAirplane = false
    @Published var hideVPN = false
    @Published var hideCarPlay = false
    @Published var hideFocus = false
    @Published var hideRotationLock = false
    @Published var hideCamMicIndicator = false
    @Published var forceDarkStatusBar = false
    @Published var forceLightStatusBar = false
    @Published var compactStatusBar = false
    
    func resetAll() {
        carrierText = ""; serviceBadge = ""; networkType = "LTE"
        signalStrength = 3; numericWifi = false; numericCellular = false
        clockText = ""; dateText = ""; iconCapacity = 8
        hideTime = false; hideBattery = false; hideWifi = false
    }
}

class InternalOptionsManager: ObservableObject {
    @Published var metalHUD = false
    @Published var gpuFrameCapture = false
    @Published var showRedrawRegions = false
    @Published var wireframeMode = false
    @Published var caLayerBorders = false
    @Published var disableMetalOptimizations = false
    @Published var accessoryDebugging = false
    @Published var mfiAuthDebugging = false
    @Published var audioRouteDebugging = false
    @Published var imessageDebugging = false
    @Published var smsRelayDebugging = false
    @Published var encryptionLogging = false
    @Published var messageSendRetryDebug = false
    @Published var continuityDebugging = false
    @Published var sharePlayDebugging = false
    @Published var airPlayDebugging = false
    @Published var airDropVerbose = false
    @Published var facetimeDebugging = false
    @Published var centerStageDebug = false
    @Published var eyeContactCorrectionDebug = false
    @Published var voiceIsolationDebug = false
    @Published var appStoreDebug = false
    @Published var downloadDebugOverlay = false
    @Published var notarizationLogging = false
    @Published var ratingsDebugMode = false
    @Published var notesDebugMode = false
    @Published var notesHandwritingDebug = false
    @Published var soundOnPaste = false
    @Published var notifySystemPastes = false
    @Published var clipboardHistoryDebug = false
    @Published var showTouchIndicators = false
    @Published var showTouchCoordinates = false
    @Published var multiTouchDebug = false
    @Published var keyboardInputDebug = false
    @Published var pencilPressureDebug = false
    @Published var networkDebugLogging = false
    @Published var httpTrafficInspector = false
    @Published var networkThrottleSimulation = false
    @Published var bandwidthMonitorOverlay = false
    @Published var siriDebugMode = false
    @Published var onDeviceSpeechDebug = false
    @Published var ttsDebug = false
    @Published var showBuildVersionStatusBar = false
    @Published var forceRTLLayout = false
    @Published var accessibilityDebugOverlay = false
    @Published var autoLayoutDebug = false
    @Published var safeAreaVisualizer = false
    @Published var bootVerboseLogging = false
    @Published var memoryPressureDebug = false
    @Published var thermalStateOverlay = false
    @Published var batteryStatsDebug = false
    @Published var cpuUsageOverlay = false
}

class FeatureFlagManager: ObservableObject {
    // Lock Screen
    @Published var lockScreenClockAnimation = false
    @Published var lockScreenDuplicate = false
    @Published var lockScreenPageDots = false
    @Published var lockScreenLiveActivities = false
    @Published var lockScreenWidgets = false
    @Published var lockScreenNotifStack = false
    @Published var lockScreenPrivacyOptions = false
    
    // Photos
    @Published var oldPhotoUI = false
    @Published var photosSearchImproved = false
    @Published var photoMemoriesEnhanced = false
    @Published var photoCinematicWallpaper = false
    
    // Home Screen
    @Published var homeScreenTinting = false
    @Published var adaptiveIcons = false
    @Published var homeScreenSearch = false
    @Published var widgetSmartStacks = false
    @Published var homeScreenIconSize = false
    
    // Keyboard
    @Published var adaptiveKeyboard = false
    @Published var keyboardHaptics = false
    @Published var predictiveKeyboard = false
    @Published var keyboardVoiceDictation = false
    
    // Notifications
    @Published var notifGroupingByApp = false
    @Published var inlineNotifPreview = false
    @Published var interactiveNotifActions = false
    @Published var liveActivityExpandedUI = false
    
    // Safari
    @Published var safariStartPageRedesign = false
    @Published var safariTabGroupsSync = false
    @Published var safariAddToHome = false
    @Published var safariReaderImproved = false
    @Published var safariPageTranslation = false
    
    // Siri & AI
    @Published var siriPersonalityV2 = false
    @Published var siriAppIntentsExpanded = false
    @Published var siriOnDeviceGPT = false
    @Published var writingTools = false
    @Published var priorityNotificationsAI = false
    @Published var smartReplyExpanded = false
    
    // App Switcher
    @Published var appSwitcherGrid = false
    @Published var appSwitcherSearch = false
    @Published var recentAppsBar = false
    
    // Dynamic Island
    @Published var diCompactMode = false
    @Published var diSportsLiveActivity = false
    @Published var diMusicExpanded = false
    @Published var diTimerExpanded = false
    @Published var diCallUI = false
    
    // Experimental
    @Published var freeformAutoLayout = false
    @Published var healthMindfulnessV2 = false
    @Published var walletRedesign = false
    @Published var mapsOfflineEnhanced = false
    @Published var weatherAIInsights = false
    @Published var messagingPollsReactions = false
    @Published var facetimeFiltersExpanded = false
    @Published var calendarSmartScheduling = false
    @Published var remindersNLParsing = false
    
    func resetAll() {
        lockScreenClockAnimation = false; lockScreenDuplicate = false
        oldPhotoUI = false; homeScreenTinting = false
        siriPersonalityV2 = false; writingTools = false
    }
}
