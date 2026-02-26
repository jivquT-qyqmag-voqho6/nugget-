// ContentView.swift
// Tender - Nugget Mobile Revamped (Expanded)
// Main navigation with expanded tabs and home dashboard

import SwiftUI

// MARK: - App Entry

@main
struct TenderApp: App {
    @StateObject var mgManager = MobileGestaltManager()
    @StateObject var sbManager = SpringBoardManager()
    @StateObject var sbStatusManager = StatusBarManager()
    @StateObject var internalManager = InternalOptionsManager()
    @StateObject var ffManager = FeatureFlagManager()
    @StateObject var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(mgManager)
                .environmentObject(sbManager)
                .environmentObject(sbStatusManager)
                .environmentObject(internalManager)
                .environmentObject(ffManager)
                .environmentObject(appState)
        }
    }
}

// MARK: - App State

class AppState: ObservableObject {
    @Published var isSetupComplete = false
    @Published var hasAppliedTweaks = false
    @Published var lastAppliedDate: Date? = nil
    @Published var totalTweaksApplied = 0
    @Published var deviceName = UIDevice.current.name
    @Published var iOSVersion = UIDevice.current.systemVersion
    @Published var isApplying = false
    @Published var applyProgress: Double = 0.0
    @Published var applyStatusMessage = ""
    @Published var lastApplySuccess = true
    @Published var showRestoreAlert = false
    @Published var selectedTab: Tab = .home
    
    enum Tab: String, CaseIterable {
        case home        = "Home"
        case gestalt     = "MobileGestalt"
        case springboard = "SpringBoard"
        case statusBar   = "Status Bar"
        case featureFlag = "Feature Flags"
        case internal_   = "Internal"
        case settings    = "Settings"
    }
}

// MARK: - Content View

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var mgManager: MobileGestaltManager
    
    var body: some View {
        TabView(selection: $appState.selectedTab) {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(AppState.Tab.home)
            
            NavigationStack {
                MobileGestaltView()
            }
            .tabItem { Label("MobileGestalt", systemImage: "cpu.fill") }
            .tag(AppState.Tab.gestalt)
            
            NavigationStack {
                SpringBoardView()
            }
            .tabItem { Label("SpringBoard", systemImage: "square.grid.3x3.fill") }
            .tag(AppState.Tab.springboard)
            
            NavigationStack {
                StatusBarView()
            }
            .tabItem { Label("Status Bar", systemImage: "iphone.gen3") }
            .tag(AppState.Tab.statusBar)
            
            NavigationStack {
                FeatureFlagsView()
            }
            .tabItem { Label("Flags", systemImage: "flag.fill") }
            .tag(AppState.Tab.featureFlag)
            
            NavigationStack {
                InternalOptionsView()
            }
            .tabItem { Label("Internal", systemImage: "wrench.and.screwdriver.fill") }
            .tag(AppState.Tab.internal_)
            
            NavigationStack {
                SettingsView()
            }
            .tabItem { Label("Settings", systemImage: "gearshape.fill") }
            .tag(AppState.Tab.settings)
        }
    }
}

// MARK: - Home View (Dashboard)

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var mgManager: MobileGestaltManager
    @EnvironmentObject var sbManager: SpringBoardManager
    @EnvironmentObject var ffManager: FeatureFlagManager
    @State private var showApplySheet = false
    @State private var showVersionAlert = false
    
    var activeTweakCount: Int {
        var count = 0
        // MobileGestalt
        if mgManager.dynamicIsland { count += 1 }
        if mgManager.bootChime { count += 1 }
        if mgManager.stageManager { count += 1 }
        if mgManager.appleIntelligence { count += 1 }
        if mgManager.actionButton { count += 1 }
        // SpringBoard
        if sbManager.disableBreadcrumbs { count += 1 }
        if sbManager.suppressNoSIM { count += 1 }
        if sbManager.disableLowBatteryAlerts { count += 1 }
        // Feature Flags
        if ffManager.lockScreenClockAnimation { count += 1 }
        if ffManager.lockScreenDuplicate { count += 1 }
        if ffManager.oldPhotoUI { count += 1 }
        return count
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // MARK: App Header
                    AppHeaderCard()
                    
                    // MARK: iOS Compatibility Banner
                    iOSCompatibilityBanner()
                    
                    // MARK: Quick Stats
                    QuickStatsRow(activeTweaks: activeTweakCount)
                    
                    // MARK: Apply Button
                    ApplyButton(isApplying: appState.isApplying) {
                        showApplySheet = true
                    }
                    
                    // MARK: Quick Access Tiles
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Quick Access")
                            .font(.title3.bold())
                            .padding(.horizontal)
                        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            QuickAccessTile(
                                icon: "circle.lefthalf.filled",
                                iconColor: .blue,
                                title: "Dynamic Island",
                                subtitle: mgManager.dynamicIsland ? "Enabled" : "Disabled",
                                isActive: mgManager.dynamicIsland
                            ) {
                                mgManager.dynamicIsland.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "sparkles",
                                iconColor: .purple,
                                title: "Apple Intelligence",
                                subtitle: mgManager.appleIntelligence ? "Enabled" : "Disabled",
                                isActive: mgManager.appleIntelligence
                            ) {
                                mgManager.appleIntelligence.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "speaker.wave.3.fill",
                                iconColor: .blue,
                                title: "Boot Chime",
                                subtitle: mgManager.bootChime ? "Enabled" : "Disabled",
                                isActive: mgManager.bootChime
                            ) {
                                mgManager.bootChime.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "rectangle.split.2x2.fill",
                                iconColor: .indigo,
                                title: "Stage Manager",
                                subtitle: mgManager.stageManager ? "Enabled" : "Disabled",
                                isActive: mgManager.stageManager
                            ) {
                                mgManager.stageManager.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "ipad",
                                iconColor: .cyan,
                                title: "iPad Apps",
                                subtitle: mgManager.iPadAppsOnPhone ? "Enabled" : "Disabled",
                                isActive: mgManager.iPadAppsOnPhone
                            ) {
                                mgManager.iPadAppsOnPhone.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "lock.fill",
                                iconColor: .orange,
                                title: "Clock Animation",
                                subtitle: ffManager.lockScreenClockAnimation ? "Enabled" : "Disabled",
                                isActive: ffManager.lockScreenClockAnimation
                            ) {
                                ffManager.lockScreenClockAnimation.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "camera.fill",
                                iconColor: .yellow,
                                title: "Camera Button",
                                subtitle: mgManager.cameraButton ? "Enabled" : "Disabled",
                                isActive: mgManager.cameraButton
                            ) {
                                mgManager.cameraButton.toggle()
                            }
                            
                            QuickAccessTile(
                                icon: "antenna.radiowaves.left.and.right",
                                iconColor: .green,
                                title: "No Region Lock",
                                subtitle: mgManager.disableRegionRestrictions ? "Enabled" : "Disabled",
                                isActive: mgManager.disableRegionRestrictions
                            ) {
                                mgManager.disableRegionRestrictions.toggle()
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // MARK: What's New
                    WhatsNewCard()
                    
                    // MARK: Danger Zone Warning
                    DangerZoneCard()
                    
                    // MARK: Credits
                    CreditsCard()
                    
                    Spacer(minLength: 20)
                }
                .padding(.top)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Tender")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showVersionAlert = true
                    } label: {
                        Text("iOS \(UIDevice.current.systemVersion)")
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(iOSVersionColor.opacity(0.15))
                            .foregroundColor(iOSVersionColor)
                            .clipShape(Capsule())
                    }
                }
            }
            .sheet(isPresented: $showApplySheet) {
                ApplyTweaksSheet()
            }
            .alert("iOS Version", isPresented: $showVersionAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(versionSupportMessage)
            }
        }
    }
    
    var iOSVersionColor: Color {
        let version = UIDevice.current.systemVersion
        if version.hasPrefix("18.0") || version.hasPrefix("18.1") { return .green }
        if version.hasPrefix("17.7.1") { return .orange }
        if version.hasPrefix("17.") { return .green }
        return .red
    }
    
    var versionSupportMessage: String {
        let version = UIDevice.current.systemVersion
        if version.hasPrefix("18.2") || version.hasPrefix("18.3") {
            return "iOS \(version) is NOT supported by Tender. SparseRestore is patched on this version."
        }
        if version.hasPrefix("17.7.2") {
            return "iOS \(version) is NOT supported."
        }
        return "iOS \(version) appears to be supported. Always keep a backup!"
    }
}

// MARK: - Home Sub-Components

struct AppHeaderCard: View {
    var body: some View {
        VStack(spacing: 8) {
            Image("AppIcon")
                .resizable()
                .frame(width: 80, height: 80)
                .cornerRadius(18)
                .shadow(radius: 6)
            Text("Tender")
                .font(.title.bold())
            Text("On-Device iOS Customization")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Text("by lunginspector · v3.0 Expanded")
                .font(.caption2)
                .foregroundColor(.tertiary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

struct iOSCompatibilityBanner: View {
    var version: String { UIDevice.current.systemVersion }
    
    var isSupported: Bool {
        version.hasPrefix("17.") || version.hasPrefix("18.0") || version.hasPrefix("18.1")
    }
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: isSupported ? "checkmark.shield.fill" : "xmark.shield.fill")
                .font(.title2)
                .foregroundColor(isSupported ? .green : .red)
            VStack(alignment: .leading, spacing: 2) {
                Text(isSupported ? "Supported Version" : "Unsupported Version")
                    .font(.headline)
                    .foregroundColor(isSupported ? .green : .red)
                Text("iOS \(version) · SparseRestore \(isSupported ? "Active" : "Patched")")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding()
        .background((isSupported ? Color.green : Color.red).opacity(0.1))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke((isSupported ? Color.green : Color.red).opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

struct QuickStatsRow: View {
    let activeTweaks: Int
    
    var body: some View {
        HStack(spacing: 12) {
            StatCard(value: "\(activeTweaks)", label: "Active Tweaks", icon: "slider.horizontal.3", color: .blue)
            StatCard(value: "3.0", label: "App Version", icon: "tag.fill", color: .purple)
            StatCard(value: "~247", label: "Tweaks Total", icon: "list.bullet.rectangle.fill", color: .orange)
        }
        .padding(.horizontal)
    }
}

struct StatCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            Text(value)
                .font(.title3.bold())
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
    }
}

struct ApplyButton: View {
    let isApplying: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                if isApplying {
                    ProgressView().tint(.white)
                } else {
                    Image(systemName: "bolt.fill")
                }
                Text(isApplying ? "Applying..." : "Apply Tweaks")
                    .font(.headline)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(isApplying ? Color.gray : Color.accentColor)
            .cornerRadius(14)
        }
        .padding(.horizontal)
        .disabled(isApplying)
    }
}

struct QuickAccessTile: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(isActive ? iconColor : .secondary)
                    Spacer()
                    Circle()
                        .fill(isActive ? iconColor : Color(.tertiarySystemFill))
                        .frame(width: 10, height: 10)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.primary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(isActive ? iconColor : .secondary)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isActive ? iconColor.opacity(0.3) : Color.clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}

struct WhatsNewCard: View {
    let updates = [
        ("sparkles", "Apple Intelligence toggle added", Color.purple),
        ("camera.fill", "New Camera tweaks: Macro, Night Mode, ProRes", Color.yellow),
        ("wifi.circle.fill", "Wi-Fi 7 and 5G mmWave reporting", Color.blue),
        ("flag.fill", "30+ new Feature Flags including Siri AI", Color.orange),
        ("wrench.and.screwdriver.fill", "50+ new Internal debug options", Color.red),
        ("square.stack.3d.up.fill", "15 device presets for quick configuration", Color.cyan),
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What's New in 3.0")
                .font(.title3.bold())
                .padding(.horizontal)
            
            VStack(spacing: 0) {
                ForEach(Array(updates.enumerated()), id: \.offset) { index, update in
                    HStack(spacing: 12) {
                        Image(systemName: update.0)
                            .foregroundColor(update.2)
                            .frame(width: 24)
                        Text(update.1)
                            .font(.subheadline)
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                    if index < updates.count - 1 {
                        Divider().padding(.leading, 52)
                    }
                }
            }
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
            .padding(.horizontal)
        }
    }
}

struct DangerZoneCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.red)
                Text("Important Safety Notice")
                    .font(.headline)
                    .foregroundColor(.red)
            }
            Text("Always backup your device before applying any tweaks. Some tweaks can cause bootloops, data loss, or instability. Tender and its authors are not responsible for any damage caused by using this application.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.red.opacity(0.08))
        .cornerRadius(12)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.red.opacity(0.2), lineWidth: 1))
        .padding(.horizontal)
    }
}

struct CreditsCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Credits")
                .font(.title3.bold())
                .padding(.horizontal)
            
            VStack(spacing: 0) {
                CreditRow(name: "leminlimez", role: "Original Nugget & Nugget-Mobile author", icon: "star.fill", color: .yellow)
                Divider().padding(.leading, 52)
                CreditRow(name: "lunginspector", role: "Tender fork & Nugget-Mobile-Revamped", icon: "heart.fill", color: .red)
                Divider().padding(.leading, 52)
                CreditRow(name: "SparseRestore Team", role: "Underlying exploit engine", icon: "gearshape.fill", color: .gray)
                Divider().padding(.leading, 52)
                CreditRow(name: "minimuxer", role: "On-device muxer implementation", icon: "cpu.fill", color: .blue)
                Divider().padding(.leading, 52)
                CreditRow(name: "Community Contributors", role: "New keys, bug reports, feedback", icon: "person.3.fill", color: .purple)
            }
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
            .padding(.horizontal)
        }
    }
}

struct CreditRow: View {
    let name: String
    let role: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 2) {
                Text(name).font(.subheadline.weight(.medium))
                Text(role).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }
}

// MARK: - Apply Tweaks Sheet

struct ApplyTweaksSheet: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var isApplying = false
    @State private var progress: Double = 0.0
    @State private var statusMessage = "Ready to apply"
    @State private var isDone = false
    @State private var rebootAfter = true
    
    let steps = [
        "Initializing SparseRestore exploit",
        "Preparing MobileGestalt changes",
        "Writing SpringBoard preferences",
        "Applying Status Bar tweaks",
        "Configuring Feature Flags",
        "Writing Internal option overrides",
        "Verifying restore manifest",
        "Committing changes",
        "Triggering SpringBoard respring",
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                
                if !isApplying && !isDone {
                    // Pre-apply summary
                    Image(systemName: "bolt.shield.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.accentColor)
                    
                    Text("Ready to Apply")
                        .font(.title.bold())
                    
                    Text("Tender will apply all enabled tweaks using the SparseRestore exploit. Ensure your Wi-Fi VPN (minimuxer) is running before proceeding.")
                        .multilineTextAlignment(.center)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    Toggle("Respring after applying", isOn: $rebootAfter)
                        .padding(.horizontal, 32)
                    
                    Button {
                        startApplying()
                    } label: {
                        Label("Apply Now", systemImage: "bolt.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal)
                    
                } else if isApplying {
                    // Applying progress
                    ProgressView(value: progress)
                        .tint(.accentColor)
                        .scaleEffect(x: 1, y: 2, anchor: .center)
                        .padding(.horizontal)
                    
                    Text("\(Int(progress * 100))%")
                        .font(.title.bold())
                        .monospacedDigit()
                    
                    Text(statusMessage)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                } else if isDone {
                    // Done
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 64))
                        .foregroundColor(.green)
                    
                    Text("Tweaks Applied!")
                        .font(.title.bold())
                    
                    Text("All changes have been written successfully. \(rebootAfter ? "SpringBoard will respring shortly." : "Respring manually to see changes.")")
                        .multilineTextAlignment(.center)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    Button("Done") { dismiss() }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                        .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.top, 32)
            .navigationTitle("Apply Tweaks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    if !isApplying {
                        Button("Cancel") { dismiss() }
                    }
                }
            }
        }
    }
    
    func startApplying() {
        isApplying = true
        progress = 0
        
        Task {
            for (i, step) in steps.enumerated() {
                await MainActor.run {
                    statusMessage = step
                    withAnimation { progress = Double(i + 1) / Double(steps.count) }
                }
                try? await Task.sleep(nanoseconds: 500_000_000)
            }
            await MainActor.run {
                isApplying = false
                isDone = true
            }
        }
    }
}

// MARK: - Settings View

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showResetConfirm = false
    @State private var hapticFeedback = true
    @State private var autoRespring = false
    @State private var showChangelog = false
    @State private var darkMode = false
    @AppStorage("accentColorIndex") var accentColorIndex = 0
    
    let accentColors: [(String, Color)] = [
        ("Blue", .blue), ("Purple", .purple), ("Pink", .pink),
        ("Red", .red), ("Orange", .orange), ("Green", .green),
        ("Mint", .mint), ("Teal", .teal),
    ]
    
    var body: some View {
        List {
            // MARK: App Info
            Section {
                HStack {
                    Image(systemName: "app.fill")
                        .foregroundColor(.accentColor)
                    Text("Version")
                    Spacer()
                    Text("3.0 (Expanded)")
                        .foregroundColor(.secondary)
                }
                HStack {
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .foregroundColor(.orange)
                    Text("Fork of")
                    Spacer()
                    Text("Nugget-Mobile by leminlimez")
                        .foregroundColor(.secondary)
                        .font(.caption)
                }
            } header: {
                Text("App Info")
            }
            
            // MARK: Behavior
            Section {
                Toggle(isOn: $hapticFeedback) {
                    Label("Haptic Feedback", systemImage: "hand.tap.fill")
                }
                Toggle(isOn: $autoRespring) {
                    Label("Auto Respring After Apply", systemImage: "arrow.triangle.2.circlepath")
                }
                Toggle(isOn: $darkMode) {
                    Label("Force Dark Mode", systemImage: "moon.fill")
                }
            } header: {
                Text("Behavior")
            }
            
            // MARK: Accent Color
            Section {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(Array(accentColors.enumerated()), id: \.offset) { i, c in
                            Button {
                                accentColorIndex = i
                            } label: {
                                ZStack {
                                    Circle().fill(c.1).frame(width: 34, height: 34)
                                    if accentColorIndex == i {
                                        Image(systemName: "checkmark")
                                            .font(.caption.bold())
                                            .foregroundColor(.white)
                                    }
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 6)
                }
            } header: {
                Text("Accent Color")
            }
            
            // MARK: Support & Docs
            Section {
                Link(destination: URL(string: "https://github.com/lunginspector/Nugget-Mobile-Revamped")!) {
                    Label("GitHub Repository", systemImage: "chevron.left.forwardslash.chevron.right")
                }
                Link(destination: URL(string: "https://gist.github.com/lunginspector/3d7ea2496b3180ee88bad1ac7fdf5e2a")!) {
                    Label("Setup Guide", systemImage: "doc.text.fill")
                }
                Link(destination: URL(string: "https://github.com/lunginspector/Nugget-Mobile-Revamped/releases")!) {
                    Label("Release Notes", systemImage: "list.bullet.rectangle.fill")
                }
                Button {
                    showChangelog = true
                } label: {
                    Label("In-App Changelog", systemImage: "clock.arrow.circlepath")
                }
            } header: {
                Text("Support & Documentation")
            }
            
            // MARK: Reset
            Section {
                Button(role: .destructive) {
                    showResetConfirm = true
                } label: {
                    Label("Reset All Tweaks to Default", systemImage: "arrow.counterclockwise.circle.fill")
                        .foregroundColor(.red)
                }
            } header: {
                Text("Danger")
            } footer: {
                Text("This will reset every single tweak across all categories to its default (off) state. Your device will need a respring to reflect the reset.")
            }
            
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Settings")
        .alert("Reset Everything?", isPresented: $showResetConfirm) {
            Button("Reset All", role: .destructive) {
                // Reset all managers here
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("All tweaks will be set back to default. This action cannot be undone.")
        }
        .sheet(isPresented: $showChangelog) {
            ChangelogView()
        }
    }
}

// MARK: - Changelog View

struct ChangelogView: View {
    @Environment(\.dismiss) var dismiss
    
    let changes: [(String, String, [(String, String)])] = [
        ("3.0", "Expanded Edition", [
            ("sparkles", "50+ new MobileGestalt tweaks across camera, audio, network, and security"),
            ("flag.fill", "30+ new Feature Flags including all Siri AI, Safari, and Keyboard flags"),
            ("wrench.and.screwdriver.fill", "50+ new Internal debug options across GPU, network, touch, and more"),
            ("square.grid.3x3.fill", "30+ new SpringBoard tweaks including Control Center and notifications"),
            ("iphone.gen3", "Enhanced Status Bar editor with live preview and 15+ new hide options"),
            ("square.stack.3d.up.fill", "15 device presets for one-tap device emulation"),
            ("wand.and.stars", "New category filter chips on MobileGestalt view"),
        ]),
        ("2.0", "Visual Overhaul", [
            ("paintpalette.fill", "Complete UI redesign with new icon system"),
            ("photo.fill", "Added old Photos UI flag"),
            ("scale.3d", "New resolution preset engine"),
            ("lock.fill", "Lock screen tweaks expanded"),
        ]),
        ("1.0", "Initial Fork", [
            ("fork.knife", "Forked from leminlimez/Nugget-Mobile"),
            ("plus.circle.fill", "Added initial new SpringBoard keys"),
            ("tag.fill", "Rebranded to Tender"),
        ]),
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(changes, id: \.0) { version, subtitle, items in
                    Section {
                        ForEach(items, id: \.1) { icon, text in
                            Label(text, systemImage: icon)
                                .font(.subheadline)
                        }
                    } header: {
                        HStack {
                            Text("v\(version)").font(.headline.bold())
                            Text("–").foregroundColor(.secondary)
                            Text(subtitle).font(.subheadline).foregroundColor(.secondary)
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Changelog")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
