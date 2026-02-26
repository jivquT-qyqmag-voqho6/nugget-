// InternalOptionsView.swift
// Tender - Nugget Mobile Revamped (Expanded)
// Massively expanded internal/debug tweaks

import SwiftUI

struct InternalOptionsView: View {
    @EnvironmentObject var internalManager: InternalOptionsManager
    @State private var showAccessWarning = false
    @State private var hasAccepted = false
    
    var body: some View {
        Group {
            if !hasAccepted {
                InternalWarningGate {
                    hasAccepted = true
                }
            } else {
                internalContent
            }
        }
        .navigationTitle("Internal Options")
        .navigationBarTitleDisplayMode(.large)
    }
    
    var internalContent: some View {
        List {
            
            // MARK: Graphics & Metal
            Section {
                IOToggleRow(
                    icon: "cpu.fill", color: .purple,
                    title: "Metal HUD Debug",
                    subtitle: "Show Metal GPU performance overlay (frame rate, memory, etc.)",
                    binding: $internalManager.metalHUD
                )
                IOToggleRow(
                    icon: "chart.bar.xaxis", color: .indigo,
                    title: "GPU Frame Capture",
                    subtitle: "Enable Metal GPU frame capture for debugging",
                    binding: $internalManager.gpuFrameCapture
                )
                IOToggleRow(
                    icon: "square.filled.on.square", color: .blue,
                    title: "Show Redrawn Regions",
                    subtitle: "Flash screen regions when they are redrawn",
                    binding: $internalManager.showRedrawRegions
                )
                IOToggleRow(
                    icon: "scale.3d", color: .cyan,
                    title: "3D Wireframe Mode",
                    subtitle: "Render UI as wireframe (extremely broken)",
                    binding: $internalManager.wireframeMode
                )
                IOToggleRow(
                    icon: "waveform.path.ecg.rectangle.fill", color: .teal,
                    title: "CoreAnimation Borders",
                    subtitle: "Draw borders around all CA layers",
                    binding: $internalManager.caLayerBorders
                )
                IOToggleRow(
                    icon: "slider.horizontal.below.sun.max", color: .orange,
                    title: "Disable Metal Optimizations",
                    subtitle: "Force Metal to use debug/unoptimized rendering",
                    binding: $internalManager.disableMetalOptimizations
                )
            } header: {
                Label("Graphics & Metal Debug", systemImage: "cube.fill")
            }
            
            // MARK: Accessories
            Section {
                IOToggleRow(
                    icon: "cable.connector", color: .gray,
                    title: "Accessory Debugging",
                    subtitle: "Verbose logging for MFi and Lightning/USB-C accessories",
                    binding: $internalManager.accessoryDebugging
                )
                IOToggleRow(
                    icon: "bolt.fill", color: .yellow,
                    title: "MFi Auth Debugging",
                    subtitle: "Debug MFi authentication chip communication",
                    binding: $internalManager.mfiAuthDebugging
                )
                IOToggleRow(
                    icon: "ear", color: .pink,
                    title: "Audio Route Debugging",
                    subtitle: "Log all audio routing events and transitions",
                    binding: $internalManager.audioRouteDebugging
                )
            } header: {
                Label("Accessories", systemImage: "cable.connector.horizontal")
            }
            
            // MARK: Messages & iMessage
            Section {
                IOToggleRow(
                    icon: "message.fill", color: .green,
                    title: "iMessage Debugging",
                    subtitle: "Verbose logging for iMessage delivery and encryption",
                    binding: $internalManager.imessageDebugging
                )
                IOToggleRow(
                    icon: "envelope.fill", color: .blue,
                    title: "SMS Relay Debugging",
                    subtitle: "Log SMS/MMS relay events through iPhone",
                    binding: $internalManager.smsRelayDebugging
                )
                IOToggleRow(
                    icon: "lock.icloud.fill", color: .cyan,
                    title: "E2E Encryption Logging",
                    subtitle: "Log end-to-end encryption key exchanges",
                    binding: $internalManager.encryptionLogging
                )
                IOToggleRow(
                    icon: "paperplane.fill", color: .indigo,
                    title: "Message Send Retry Debug",
                    subtitle: "Debug retry logic for failed message sends",
                    binding: $internalManager.messageSendRetryDebug
                )
            } header: {
                Label("Messages & iMessage", systemImage: "message.fill")
            }
            
            // MARK: Continuity & Handoff
            Section {
                IOToggleRow(
                    icon: "iphone.and.arrow.forward", color: .blue,
                    title: "Continuity Debugging",
                    subtitle: "Verbose Handoff, AirDrop and Continuity logging",
                    binding: $internalManager.continuityDebugging
                )
                IOToggleRow(
                    icon: "shareplay", color: .purple,
                    title: "SharePlay Debugging",
                    subtitle: "Log SharePlay session events and media sync",
                    binding: $internalManager.sharePlayDebugging
                )
                IOToggleRow(
                    icon: "airplayvideo", color: .orange,
                    title: "AirPlay Debugging",
                    subtitle: "Verbose AirPlay stream and discovery logging",
                    binding: $internalManager.airPlayDebugging
                )
                IOToggleRow(
                    icon: "airdrop", color: .blue,
                    title: "AirDrop Verbose Mode",
                    subtitle: "Log all AirDrop peer discovery and transfer events",
                    binding: $internalManager.airDropVerbose
                )
            } header: {
                Label("Continuity & Handoff", systemImage: "iphone.and.arrow.forward")
            }
            
            // MARK: FaceTime & Video
            Section {
                IOToggleRow(
                    icon: "video.fill", color: .green,
                    title: "FaceTime Debugging",
                    subtitle: "Verbose FaceTime call and media pipeline logging",
                    binding: $internalManager.facetimeDebugging
                )
                IOToggleRow(
                    icon: "person.crop.rectangle.fill", color: .blue,
                    title: "Center Stage Debug",
                    subtitle: "Log Center Stage tracking and framing events",
                    binding: $internalManager.centerStageDebug
                )
                IOToggleRow(
                    icon: "eye.fill", color: .cyan,
                    title: "Eye Contact Correction Debug",
                    subtitle: "Log eye contact correction model events",
                    binding: $internalManager.eyeContactCorrectionDebug
                )
                IOToggleRow(
                    icon: "waveform.and.mic", color: .orange,
                    title: "Voice Isolation Debug",
                    subtitle: "Log Voice Isolation and Wide Spectrum events",
                    binding: $internalManager.voiceIsolationDebug
                )
            } header: {
                Label("FaceTime & Video", systemImage: "video.fill")
            }
            
            // MARK: App Store
            Section {
                IOToggleRow(
                    icon: "bag.fill", color: .blue,
                    title: "App Store Debug Gesture",
                    subtitle: "Enable hidden debug menu in App Store (shake gesture)",
                    binding: $internalManager.appStoreDebug
                )
                IOToggleRow(
                    icon: "arrow.down.circle.fill", color: .cyan,
                    title: "Download Debug Overlay",
                    subtitle: "Show download progress debug info",
                    binding: $internalManager.downloadDebugOverlay
                )
                IOToggleRow(
                    icon: "checkmark.seal.fill", color: .green,
                    title: "Notarization Bypass Logging",
                    subtitle: "Log app notarization check results",
                    binding: $internalManager.notarizationLogging
                )
                IOToggleRow(
                    icon: "star.fill", color: .yellow,
                    title: "Ratings Debug Mode",
                    subtitle: "Force show app rating dialog at will",
                    binding: $internalManager.ratingsDebugMode
                )
            } header: {
                Label("App Store", systemImage: "bag.fill")
            }
            
            // MARK: Notes App
            Section {
                IOToggleRow(
                    icon: "note.text", color: .yellow,
                    title: "Notes Debug Mode",
                    subtitle: "Show internal Notes sync and database debug info",
                    binding: $internalManager.notesDebugMode
                )
                IOToggleRow(
                    icon: "pencil.and.scribble", color: .orange,
                    title: "Notes Handwriting Debug",
                    subtitle: "Log Apple Pencil and handwriting recognition events",
                    binding: $internalManager.notesHandwritingDebug
                )
            } header: {
                Label("Notes App", systemImage: "note.text")
            }
            
            // MARK: Paste & Clipboard
            Section {
                IOToggleRow(
                    icon: "doc.on.clipboard.fill", color: .blue,
                    title: "Play Sound on Paste",
                    subtitle: "Audible sound when content is pasted",
                    binding: $internalManager.soundOnPaste
                )
                IOToggleRow(
                    icon: "bell.and.waves.left.and.right.fill", color: .purple,
                    title: "Show Notifications for System Pastes",
                    subtitle: "Notification when system performs paste operations",
                    binding: $internalManager.notifySystemPastes
                )
                IOToggleRow(
                    icon: "doc.badge.clock.fill", color: .orange,
                    title: "Clipboard History Debug",
                    subtitle: "Log all clipboard read/write operations",
                    binding: $internalManager.clipboardHistoryDebug
                )
            } header: {
                Label("Paste & Clipboard", systemImage: "doc.on.clipboard")
            }
            
            // MARK: Touch & Input
            Section {
                IOToggleRow(
                    icon: "hand.point.up.fill", color: .blue,
                    title: "Show Touch Indicators",
                    subtitle: "Display circles at touch points on screen",
                    binding: $internalManager.showTouchIndicators
                )
                IOToggleRow(
                    icon: "cursorarrow.click", color: .cyan,
                    title: "Show Touch Coordinates",
                    subtitle: "Display X/Y coordinates alongside touches",
                    binding: $internalManager.showTouchCoordinates
                )
                IOToggleRow(
                    icon: "hand.raised.fingers.spread", color: .orange,
                    title: "Multi-Touch Debug",
                    subtitle: "Display all simultaneous touch points",
                    binding: $internalManager.multiTouchDebug
                )
                IOToggleRow(
                    icon: "keyboard.fill", color: .gray,
                    title: "Keyboard Input Debug",
                    subtitle: "Log all keyboard input events",
                    binding: $internalManager.keyboardInputDebug
                )
                IOToggleRow(
                    icon: "applepencil.tip", color: .blue,
                    title: "Apple Pencil Pressure Debug",
                    subtitle: "Visualize Pencil pressure and tilt in real-time",
                    binding: $internalManager.pencilPressureDebug
                )
            } header: {
                Label("Touch & Input", systemImage: "hand.tap.fill")
            }
            
            // MARK: Network & Internet
            Section {
                IOToggleRow(
                    icon: "network", color: .blue,
                    title: "Network Debug Logging",
                    subtitle: "Verbose logging for all network connections",
                    binding: $internalManager.networkDebugLogging
                )
                IOToggleRow(
                    icon: "arrow.up.arrow.down.circle.fill", color: .green,
                    title: "HTTP Traffic Inspector",
                    subtitle: "Log HTTP/HTTPS request and response data",
                    binding: $internalManager.httpTrafficInspector
                )
                IOToggleRow(
                    icon: "wifi.slash", color: .red,
                    title: "Network Throttle Simulation",
                    subtitle: "Simulate slow network connections for debugging",
                    binding: $internalManager.networkThrottleSimulation
                )
                IOToggleRow(
                    icon: "chart.xyaxis.line", color: .orange,
                    title: "Bandwidth Monitor Overlay",
                    subtitle: "Show real-time network bandwidth usage overlay",
                    binding: $internalManager.bandwidthMonitorOverlay
                )
            } header: {
                Label("Network & Internet", systemImage: "network")
            }
            
            // MARK: Siri & Voice
            Section {
                IOToggleRow(
                    icon: "mic.fill", color: .purple,
                    title: "Siri Debug Mode",
                    subtitle: "Show Siri confidence scores and recognition debug",
                    binding: $internalManager.siriDebugMode
                )
                IOToggleRow(
                    icon: "waveform.badge.mic", color: .indigo,
                    title: "On-Device Speech Debug",
                    subtitle: "Log on-device speech recognition model events",
                    binding: $internalManager.onDeviceSpeechDebug
                )
                IOToggleRow(
                    icon: "speaker.wave.3.fill", color: .blue,
                    title: "Text-to-Speech Debug",
                    subtitle: "Verbose TTS synthesis and voice data logging",
                    binding: $internalManager.ttsDebug
                )
            } header: {
                Label("Siri & Voice", systemImage: "mic.fill")
            }
            
            // MARK: Layout & Accessibility
            Section {
                IOToggleRow(
                    icon: "textformat.abc.dottedunderline", color: .blue,
                    title: "Show Build Version in Status Bar",
                    subtitle: "Display iOS version + build number in status bar",
                    binding: $internalManager.showBuildVersionStatusBar
                )
                IOToggleRow(
                    icon: "arrow.right.and.line.vertical.and.arrow.left", color: .orange,
                    title: "Force Right-to-Left Layout",
                    subtitle: "Mirror the entire interface to right-to-left direction",
                    binding: $internalManager.forceRTLLayout
                )
                IOToggleRow(
                    icon: "accessibility.fill", color: .blue,
                    title: "Accessibility Debug Overlay",
                    subtitle: "Show VoiceOver element boundaries and focus ring",
                    binding: $internalManager.accessibilityDebugOverlay
                )
                IOToggleRow(
                    icon: "rectangle.dashed", color: .teal,
                    title: "Auto Layout Debug",
                    subtitle: "Highlight Auto Layout constraint conflicts",
                    binding: $internalManager.autoLayoutDebug
                )
                IOToggleRow(
                    icon: "square.dashed.inset.filled", color: .purple,
                    title: "Safe Area Visualizer",
                    subtitle: "Show safe area insets as colored overlays",
                    binding: $internalManager.safeAreaVisualizer
                )
            } header: {
                Label("Layout & Accessibility", systemImage: "rectangle.dashed")
            }
            
            // MARK: System & Boot
            Section {
                IOToggleRow(
                    icon: "power.circle.fill", color: .red,
                    title: "Boot Time Verbose Logging",
                    subtitle: "Log detailed startup and daemon launch timing",
                    binding: $internalManager.bootVerboseLogging
                )
                IOToggleRow(
                    icon: "memorychip.fill", color: .gray,
                    title: "Memory Pressure Debug",
                    subtitle: "Log memory warnings and jettison events",
                    binding: $internalManager.memoryPressureDebug
                )
                IOToggleRow(
                    icon: "thermometer.medium", color: .red,
                    title: "Thermal State Overlay",
                    subtitle: "Show device thermal state in real-time overlay",
                    binding: $internalManager.thermalStateOverlay
                )
                IOToggleRow(
                    icon: "battery.bolt.fill", color: .yellow,
                    title: "Battery Stats Debug",
                    subtitle: "Show detailed battery cycle and health data",
                    binding: $internalManager.batteryStatsDebug
                )
                IOToggleRow(
                    icon: "waveform.path.ecg", color: .green,
                    title: "CPU Usage Overlay",
                    subtitle: "Show per-core CPU usage as on-screen chart",
                    binding: $internalManager.cpuUsageOverlay
                )
            } header: {
                Label("System & Boot", systemImage: "gearshape.2.fill")
            }
            
        }
        .listStyle(.insetGrouped)
    }
}

// MARK: - Warning Gate

struct InternalWarningGate: View {
    let onAccept: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "exclamationmark.shield.fill")
                .font(.system(size: 64))
                .foregroundStyle(.red, .red.opacity(0.2))
            
            VStack(spacing: 8) {
                Text("Internal Options")
                    .font(.title.bold())
                Text("These are Apple-internal debug settings. Enabling them may cause instability, battery drain, excessive logging, or UI issues.")
                    .multilineTextAlignment(.center)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
            }
            
            VStack(spacing: 12) {
                Button {
                    onAccept()
                } label: {
                    Text("I Understand, Show Options")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                
                Text("For developer and advanced users only")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
    }
}

// MARK: - Row Component

struct IOToggleRow: View {
    let icon: String
    let color: Color
    let title: String
    let subtitle: String
    @Binding var binding: Bool
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(color)
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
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
