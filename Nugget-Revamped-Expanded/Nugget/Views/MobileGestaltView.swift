// MobileGestaltView.swift
// Tender - Nugget Mobile Revamped (Expanded)
// Massively expanded MobileGestalt tweaks

import SwiftUI

// MARK: - MobileGestalt Keys

struct MGKeys {
    // Device Identity
    static let dynamicIsland         = "oPeik/9e8lQWMszEjbPzng"
    static let modelName             = "ArtworkDeviceProductDescription"
    static let boardId               = "BoardId"
    static let chipID                = "ChipID"
    static let hwModel               = "HWModelStr"
    static let deviceClass           = "DeviceClass"
    static let uniqueDeviceID        = "UniqueDeviceID"
    static let serialNumber          = "SerialNumber"
    static let regionInfo            = "RegionInfo"
    static let regionCode            = "RegionCode"
    
    // Display & Resolution
    static let resolution            = "IOMobileFramebuffer"
    static let scaleFactor           = "IOMobileScaleFactor"
    static let nativeDisplaySize     = "NativeDisplaySize"
    static let displayHeight         = "physical-screen-height"
    static let displayWidth          = "physical-screen-width"
    static let displayRotation       = "DisplayRotation"
    static let displayZoomSupported  = "DisplayZoomSupported"
    static let supportsHDR           = "SupportedKeyboardsMetadata"
    static let proMotion             = "ProMotion"
    static let alwaysOnDisplay       = "OtherCPN"
    static let peakBrightness        = "PeakBrightness"
    
    // Camera
    static let cameraButton          = "CameraButton"
    static let lidar                 = "SupportedDeviceWidthsForLidar"
    static let frontCameraResolution = "FrontCameraResolution"
    static let mainCameraResolution  = "MainCameraResolution"
    static let zoomCameraResolution  = "ZoomCameraResolution"
    static let appleProRes           = "AppleProResVideoEnabled"
    static let cinematicMode         = "CinematicVideoEnabled"
    static let actionMode            = "ActionModeEnabled"
    static let macroMode             = "MacroModeEnabled"
    static let nightMode             = "NightModeSupported"
    
    // Audio
    static let bootChime             = "com.apple.system.bootchime"
    static let ringer                = "com.apple.system.ringer"
    static let spatialAudio          = "com.apple.system.spatialaudio"
    static let losslessAudio         = "com.apple.system.losslessaudio"
    static let dolbyAtmos            = "com.apple.system.dolbyatmos"
    
    // Haptics
    static let hapticsEnabled        = "com.apple.system.haptics"
    static let crownHaptics          = "crown-haptics"
    static let keyboardHaptics       = "keyboard-haptics"
    
    // Sensors & Hardware
    static let actionButton          = "IsActionButtonSupported"
    static let pencilSupport         = "com.apple.system.apple-pencil"
    static let applePay              = "com.apple.system.apple-pay"
    static let nfc                   = "com.apple.system.nfc"
    static let uwb                   = "com.apple.system.uwb"
    static let satellite             = "com.apple.system.satellite"
    static let collisionSOS          = "com.apple.system.emergency-sos-capable"
    static let threadRadio           = "com.apple.system.thread"
    
    // Stage Manager & iPad Features
    static let stageManager          = "DisplayTopNotchHeight"
    static let medusa                = "SBSUIiPadMultitaskingEnabled"
    static let iPadAppsOnPhone       = "9MZ5AdH43csAUajl/dU+IQ"
    static let scribble              = "com.apple.system.scribble"
    static let sidecar               = "com.apple.system.sidecar"
    
    // Security & Privacy
    static let secureEnclave         = "com.apple.system.secure-enclave"
    static let touchID               = "com.apple.system.touch-id"
    static let faceID                = "com.apple.system.face-id"
    static let opticID               = "com.apple.system.optic-id"
    static let disableRegionRestr    = "com.apple.system.disable-region-restrictions"
    
    // Connectivity
    static let esim                  = "com.apple.system.esim"
    static let dualSim               = "com.apple.system.dual-sim"
    static let wifi6E                = "com.apple.system.wifi-6e"
    static let wifi7                 = "com.apple.system.wifi-7"
    static let bluetooth5            = "com.apple.system.bluetooth-5"
    static let mmWave                = "com.apple.system.mmwave"
    
    // Internal Storage & Performance
    static let internalStorage       = "InternalStorageCapacity"
    static let appleInternalInstall  = "AppleInternal"
    static let thermalStatus         = "com.apple.system.thermal"
    
    // Apple Intelligence
    static let appleIntelligence     = "EligibilityResponseData"
    
    // Misc
    static let wallpaperParallax     = "DisableWallpaperParallax"
}

// MARK: - Preset Model

struct DevicePreset: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let icon: String
    let modelName: String
    let chipID: String
    let boardID: String
    let hasDynamicIsland: Bool
    let hasActionButton: Bool
    let hasProRes: Bool
    let hasLidar: Bool
    let description: String
}

// MARK: - Main View

struct MobileGestaltView: View {
    @EnvironmentObject var mgManager: MobileGestaltManager
    @State private var showPresets = false
    @State private var showCustomKeys = false
    @State private var showResetAlert = false
    @State private var searchText = ""
    @State private var selectedCategory: MGCategory = .all
    
    enum MGCategory: String, CaseIterable {
        case all        = "All"
        case display    = "Display"
        case camera     = "Camera"
        case audio      = "Audio"
        case hardware   = "Hardware"
        case network    = "Network"
        case ipad       = "iPad"
        case security   = "Security"
        case advanced   = "Advanced"
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Category Picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(MGCategory.allCases, id: \.self) { cat in
                            CategoryChip(title: cat.rawValue, isSelected: selectedCategory == cat) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedCategory = cat
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                }
                .background(Color(.systemGroupedBackground))
                
                List {
                    // MARK: Quick Presets Banner
                    Section {
                        Button {
                            showPresets = true
                        } label: {
                            HStack {
                                Image(systemName: "square.stack.3d.up.fill")
                                    .font(.title2)
                                    .foregroundColor(.purple)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Device Presets")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                    Text("Apply tweaks from another device model instantly")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    
                    // MARK: Display Tweaks
                    if selectedCategory == .all || selectedCategory == .display {
                        Section {
                            MGToggleRow(
                                icon: "circle.lefthalf.filled",
                                iconColor: .blue,
                                title: "Dynamic Island",
                                subtitle: "Enables Dynamic Island on supported/unsupported devices",
                                binding: $mgManager.dynamicIsland,
                                warning: "May cause visual glitches on devices without the hardware cutout."
                            )
                            
                            NavigationLink {
                                ResolutionChangerView()
                            } label: {
                                MGNavRow(
                                    icon: "aspectratio.fill",
                                    iconColor: .cyan,
                                    title: "Resolution Changer",
                                    subtitle: mgManager.resolutionPreset ?? "Default"
                                )
                            }
                            
                            MGToggleRow(
                                icon: "rectangle.3.group.fill",
                                iconColor: .indigo,
                                title: "ProMotion (120Hz)",
                                subtitle: "Force-enable 120Hz ProMotion display refresh",
                                binding: $mgManager.proMotion
                            )
                            
                            MGToggleRow(
                                icon: "sun.max.fill",
                                iconColor: .orange,
                                title: "Always On Display",
                                subtitle: "Enable Always On Display (requires AOD hardware)",
                                binding: $mgManager.alwaysOnDisplay,
                                requiresiOS18: true
                            )
                            
                            MGToggleRow(
                                icon: "wand.and.rays",
                                iconColor: .yellow,
                                title: "True Tone",
                                subtitle: "Force-enable True Tone display adjustment",
                                binding: $mgManager.trueTone
                            )
                            
                            MGToggleRow(
                                icon: "display",
                                iconColor: .mint,
                                title: "Display Zoom Support",
                                subtitle: "Enable Display Zoom (larger UI elements)",
                                binding: $mgManager.displayZoom
                            )
                            
                            MGToggleRow(
                                icon: "square.and.arrow.up.trianglebadge.exclamationmark",
                                iconColor: .red,
                                title: "Peak HDR Brightness",
                                subtitle: "Unlock maximum HDR brightness level",
                                binding: $mgManager.peakBrightness
                            )
                            
                            MGToggleRow(
                                icon: "arrow.left.and.right",
                                iconColor: .teal,
                                title: "Disable Wallpaper Parallax",
                                subtitle: "Remove the depth effect on wallpapers",
                                binding: $mgManager.disableWallpaperParallax
                            )
                            
                        } header: {
                            MGSectionHeader(icon: "display", title: "Display")
                        }
                    }
                    
                    // MARK: Camera Tweaks
                    if selectedCategory == .all || selectedCategory == .camera {
                        Section {
                            MGToggleRow(
                                icon: "camera.fill",
                                iconColor: .yellow,
                                title: "Camera Control Button",
                                subtitle: "Enable the Camera Control hardware button",
                                binding: $mgManager.cameraButton,
                                requiresiOS18: true
                            )
                            
                            MGToggleRow(
                                icon: "livephoto",
                                iconColor: .orange,
                                title: "Apple ProRes Video",
                                subtitle: "Enable ProRes video recording capability",
                                binding: $mgManager.appleProRes
                            )
                            
                            MGToggleRow(
                                icon: "film.stack",
                                iconColor: .purple,
                                title: "Cinematic Mode",
                                subtitle: "Enable Cinematic video recording",
                                binding: $mgManager.cinematicMode
                            )
                            
                            MGToggleRow(
                                icon: "figure.run",
                                iconColor: .green,
                                title: "Action Mode",
                                subtitle: "Enable Action mode for stabilized video",
                                binding: $mgManager.actionMode
                            )
                            
                            MGToggleRow(
                                icon: "camera.macro",
                                iconColor: .yellow,
                                title: "Macro Photography",
                                subtitle: "Enable macro mode for ultra-close photography",
                                binding: $mgManager.macroMode
                            )
                            
                            MGToggleRow(
                                icon: "moon.fill",
                                iconColor: .indigo,
                                title: "Night Mode",
                                subtitle: "Enable Night Mode for low-light photos",
                                binding: $mgManager.nightMode
                            )
                            
                            MGToggleRow(
                                icon: "camera.metering.spot",
                                iconColor: .red,
                                title: "LiDAR Scanner",
                                subtitle: "Report LiDAR scanner as supported",
                                binding: $mgManager.lidar
                            )
                        } header: {
                            MGSectionHeader(icon: "camera.fill", title: "Camera")
                        }
                    }
                    
                    // MARK: Audio Tweaks
                    if selectedCategory == .all || selectedCategory == .audio {
                        Section {
                            MGToggleRow(
                                icon: "speaker.wave.3.fill",
                                iconColor: .blue,
                                title: "Boot Chime",
                                subtitle: "Play a chime sound when the device powers on",
                                binding: $mgManager.bootChime
                            )
                            
                            MGToggleRow(
                                icon: "airpodsmax",
                                iconColor: .cyan,
                                title: "Spatial Audio",
                                subtitle: "Enable Spatial Audio and head tracking",
                                binding: $mgManager.spatialAudio
                            )
                            
                            MGToggleRow(
                                icon: "waveform",
                                iconColor: .green,
                                title: "Lossless Audio",
                                subtitle: "Enable Apple Lossless streaming (ALAC)",
                                binding: $mgManager.losslessAudio
                            )
                            
                            MGToggleRow(
                                icon: "dot.radiowaves.left.and.right",
                                iconColor: .purple,
                                title: "Dolby Atmos",
                                subtitle: "Enable Dolby Atmos for supported content",
                                binding: $mgManager.dolbyAtmos
                            )
                        } header: {
                            MGSectionHeader(icon: "speaker.wave.2.fill", title: "Audio")
                        }
                    }
                    
                    // MARK: Hardware & Sensors
                    if selectedCategory == .all || selectedCategory == .hardware {
                        Section {
                            MGToggleRow(
                                icon: "button.angledleft.and.angledright.and.dot.fill",
                                iconColor: .orange,
                                title: "Action Button",
                                subtitle: "Enable the customizable Action button",
                                binding: $mgManager.actionButton
                            )
                            
                            MGToggleRow(
                                icon: "applepencil",
                                iconColor: .gray,
                                title: "Apple Pencil Support",
                                subtitle: "Enable Apple Pencil input on this device",
                                binding: $mgManager.pencilSupport
                            )
                            
                            MGToggleRow(
                                icon: "wave.3.right.circle.fill",
                                iconColor: .green,
                                title: "NFC",
                                subtitle: "Report NFC capability as available",
                                binding: $mgManager.nfcEnabled
                            )
                            
                            MGToggleRow(
                                icon: "antenna.radiowaves.left.and.right",
                                iconColor: .indigo,
                                title: "Ultra Wideband (UWB)",
                                subtitle: "Enable Ultra Wideband chip features",
                                binding: $mgManager.uwb
                            )
                            
                            MGToggleRow(
                                icon: "satellite",
                                iconColor: .orange,
                                title: "Satellite Connectivity",
                                subtitle: "Enable Emergency SOS via satellite",
                                binding: $mgManager.satellite
                            )
                            
                            MGToggleRow(
                                icon: "exclamationmark.triangle.fill",
                                iconColor: .red,
                                title: "Collision SOS",
                                subtitle: "Enable crash detection and automatic emergency contact",
                                binding: $mgManager.collisionSOS
                            )
                            
                            MGToggleRow(
                                icon: "house.fill",
                                iconColor: .yellow,
                                title: "Thread Radio",
                                subtitle: "Enable Thread smart home networking radio",
                                binding: $mgManager.threadRadio
                            )
                            
                            MGToggleRow(
                                icon: "hand.tap.fill",
                                iconColor: .pink,
                                title: "Haptics Engine",
                                subtitle: "Force-enable the Taptic Engine haptics",
                                binding: $mgManager.hapticsEnabled
                            )
                            
                            NavigationLink {
                                ModelNameSetterView()
                            } label: {
                                MGNavRow(
                                    icon: "iphone",
                                    iconColor: .blue,
                                    title: "Model Name",
                                    subtitle: mgManager.modelName ?? "Default"
                                )
                            }
                            
                        } header: {
                            MGSectionHeader(icon: "cpu.fill", title: "Hardware & Sensors")
                        }
                    }
                    
                    // MARK: Network Tweaks
                    if selectedCategory == .all || selectedCategory == .network {
                        Section {
                            MGToggleRow(
                                icon: "simcard.fill",
                                iconColor: .blue,
                                title: "eSIM Support",
                                subtitle: "Report eSIM capability as available",
                                binding: $mgManager.esim
                            )
                            
                            MGToggleRow(
                                icon: "simcard.2.fill",
                                iconColor: .cyan,
                                title: "Dual SIM",
                                subtitle: "Enable dual physical/eSIM support",
                                binding: $mgManager.dualSim
                            )
                            
                            MGToggleRow(
                                icon: "wifi",
                                iconColor: .blue,
                                title: "Wi-Fi 6E",
                                subtitle: "Report Wi-Fi 6E (6 GHz band) support",
                                binding: $mgManager.wifi6E
                            )
                            
                            MGToggleRow(
                                icon: "wifi.circle.fill",
                                iconColor: .purple,
                                title: "Wi-Fi 7",
                                subtitle: "Report Wi-Fi 7 (Multi-Link Operation) support",
                                binding: $mgManager.wifi7
                            )
                            
                            MGToggleRow(
                                icon: "antenna.radiowaves.left.and.right.circle.fill",
                                iconColor: .red,
                                title: "5G mmWave",
                                subtitle: "Report mmWave 5G radio support",
                                binding: $mgManager.mmWave
                            )
                            
                            MGToggleRow(
                                icon: "globe.americas.fill",
                                iconColor: .green,
                                title: "Disable Region Restrictions",
                                subtitle: "Remove region locks (e.g. camera shutter sound)",
                                binding: $mgManager.disableRegionRestrictions
                            )
                            
                        } header: {
                            MGSectionHeader(icon: "network", title: "Network & Cellular")
                        }
                    }
                    
                    // MARK: iPad / Multitasking
                    if selectedCategory == .all || selectedCategory == .ipad {
                        Section {
                            MGToggleRow(
                                icon: "rectangle.split.2x2.fill",
                                iconColor: .blue,
                                title: "Stage Manager",
                                subtitle: "Enable Stage Manager multitasking UI",
                                binding: $mgManager.stageManager
                            )
                            
                            MGToggleRow(
                                icon: "rectangle.grid.2x2.fill",
                                iconColor: .cyan,
                                title: "Medusa (iPad Multitasking)",
                                subtitle: "Enable iPad-style split-screen multitasking",
                                binding: $mgManager.medusa
                            )
                            
                            MGToggleRow(
                                icon: "ipad",
                                iconColor: .indigo,
                                title: "iPad Apps on iPhone",
                                subtitle: "Run iPad-only apps on iPhone",
                                binding: $mgManager.iPadAppsOnPhone
                            )
                            
                            MGToggleRow(
                                icon: "applepencil.and.scribble",
                                iconColor: .orange,
                                title: "Scribble",
                                subtitle: "Enable Apple Pencil Scribble text input",
                                binding: $mgManager.scribble
                            )
                            
                            MGToggleRow(
                                icon: "laptopcomputer.and.ipad",
                                iconColor: .purple,
                                title: "Sidecar",
                                subtitle: "Use this device as a Mac display via Sidecar",
                                binding: $mgManager.sidecar
                            )
                            
                        } header: {
                            MGSectionHeader(icon: "ipad.landscape", title: "iPad & Multitasking")
                        }
                    }
                    
                    // MARK: Security & Identity
                    if selectedCategory == .all || selectedCategory == .security {
                        Section {
                            MGToggleRow(
                                icon: "faceid",
                                iconColor: .green,
                                title: "Face ID",
                                subtitle: "Report Face ID as supported",
                                binding: $mgManager.faceID
                            )
                            
                            MGToggleRow(
                                icon: "touchid",
                                iconColor: .orange,
                                title: "Touch ID",
                                subtitle: "Report Touch ID fingerprint sensor as supported",
                                binding: $mgManager.touchID
                            )
                            
                            MGToggleRow(
                                icon: "eye.fill",
                                iconColor: .purple,
                                title: "Optic ID",
                                subtitle: "Enable Optic ID (Vision Pro eye authentication)",
                                binding: $mgManager.opticID
                            )
                            
                            MGToggleRow(
                                icon: "creditcard.fill",
                                iconColor: .blue,
                                title: "Apple Pay",
                                subtitle: "Report Apple Pay as available on this device",
                                binding: $mgManager.applePay
                            )
                            
                        } header: {
                            MGSectionHeader(icon: "lock.shield.fill", title: "Security & Biometrics")
                        }
                    }
                    
                    // MARK: Apple Intelligence
                    Section {
                        MGToggleRow(
                            icon: "apple.intelligence",
                            iconColor: .black,
                            title: "Apple Intelligence",
                            subtitle: "Force-enable Apple Intelligence AI features",
                            binding: $mgManager.appleIntelligence,
                            requiresiOS18: true,
                            warning: "Requires compatible hardware. May cause issues on unsupported devices."
                        )
                    } header: {
                        MGSectionHeader(icon: "sparkles", title: "Apple Intelligence")
                    }
                    
                    // MARK: Internal & Apple Use
                    if selectedCategory == .all || selectedCategory == .advanced {
                        Section {
                            MGToggleRow(
                                icon: "building.2.fill",
                                iconColor: .red,
                                title: "Apple Internal Install",
                                subtitle: "Enable internal Apple employee debugging features",
                                binding: $mgManager.appleInternalInstall,
                                warning: "Enables internal Apple debugging. Do not use unless you know what you're doing."
                            )
                            
                            MGToggleRow(
                                icon: "internaldrive.fill",
                                iconColor: .gray,
                                title: "Internal Storage Info",
                                subtitle: "Show raw internal storage capacity in Settings",
                                binding: $mgManager.internalStorage
                            )
                            
                            NavigationLink {
                                CustomMGKeysView()
                            } label: {
                                MGNavRow(
                                    icon: "slider.horizontal.3",
                                    iconColor: .orange,
                                    title: "Custom MGA Keys",
                                    subtitle: "\(mgManager.customKeys.count) custom key(s) set"
                                )
                            }
                            
                        } header: {
                            MGSectionHeader(icon: "wrench.and.screwdriver.fill", title: "Advanced / Internal")
                        } footer: {
                            Text("⚠️ Advanced tweaks may cause bootloops or unexpected behavior. Always have a backup.")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }
                    
                    // MARK: Reset Section
                    Section {
                        Button(role: .destructive) {
                            showResetAlert = true
                        } label: {
                            Label("Reset All MobileGestalt Tweaks", systemImage: "arrow.counterclockwise.circle.fill")
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .searchable(text: $searchText, prompt: "Search tweaks…")
            }
            .navigationTitle("MobileGestalt")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showPresets = true
                    } label: {
                        Image(systemName: "square.stack.3d.up")
                    }
                }
            }
            .sheet(isPresented: $showPresets) {
                DevicePresetsView()
            }
            .alert("Reset All Tweaks?", isPresented: $showResetAlert) {
                Button("Reset", role: .destructive) {
                    mgManager.resetAll()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This will revert all MobileGestalt tweaks to their default values.")
            }
        }
    }
}

// MARK: - Supporting Views

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(isSelected ? Color.accentColor : Color(.secondarySystemGroupedBackground))
                .foregroundColor(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct MGSectionHeader: View {
    let icon: String
    let title: String
    
    var body: some View {
        Label(title, systemImage: icon)
            .font(.footnote)
            .fontWeight(.semibold)
            .textCase(.uppercase)
    }
}

struct MGToggleRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var binding: Bool
    var requiresiOS18: Bool = false
    var warning: String? = nil
    @State private var showWarning = false
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconColor)
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 32, height: 32)
            }
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Text(title)
                        .font(.body)
                    if requiresiOS18 {
                        Text("18+")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.15))
                            .foregroundColor(.blue)
                            .clipShape(Capsule())
                    }
                }
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            Spacer()
            if let warn = warning {
                Button {
                    showWarning = true
                } label: {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.yellow)
                }
                .alert("Warning", isPresented: $showWarning) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text(warn)
                }
                .buttonStyle(.plain)
            }
            Toggle("", isOn: $binding)
                .labelsHidden()
        }
        .padding(.vertical, 2)
    }
}

struct MGNavRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconColor)
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 32, height: 32)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.body)
                Text(subtitle).font(.caption).foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}
