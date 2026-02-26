// FeatureFlagsView.swift
// Tender - Nugget Mobile Revamped (Expanded)
// Massively expanded iOS feature flags

import SwiftUI

// MARK: - Feature Flag Keys

struct FeatureFlagKeys {
    // Lock Screen
    static let lockScreenClockAnim       = "lockScreenClockAnimation"
    static let lockScreenDuplicate       = "duplicateLockScreen"
    static let lockScreenPageDots        = "lockScreenPageDots"
    static let lockScreenLiveActivities  = "lockScreenLiveActivities"
    static let lockScreenWidgets         = "lockScreenWidgetsFull"
    static let lockScreenNotifStack      = "lockScreenNotifStack"
    static let lockScreenPrivacyOptions  = "lockScreenPrivacyOptions"
    
    // Photos
    static let oldPhotoUI                = "oldPhotoUI"
    static let photosSearchImproved      = "photosSearchImproved"
    static let photoMemoriesEnhanced     = "photoMemoriesEnhanced"
    static let photoCinematicWallpaper   = "photoCinematicWallpaper"
    
    // Home Screen
    static let homeScreenTinting         = "homeScreenTinting"
    static let adaptiveIcons             = "adaptiveIcons"
    static let homeScreenSearch          = "homeScreenSearchBar"
    static let widgetSmartStacks         = "widgetSmartStacks"
    static let homeScreenIconSize        = "homeScreenIconSizeAdjust"
    
    // Keyboard
    static let adaptiveKeyboard          = "adaptiveKeyboard"
    static let keyboardHaptics           = "keyboardHapticsNew"
    static let predictiveKeyboard        = "predictiveKeyboardGPT"
    static let keyboardVoiceDictation    = "keyboardVoiceDictationImproved"
    
    // Notifications
    static let notifGrouping             = "notificationGroupingByApp"
    static let notifPreview              = "inlineNotificationPreview"
    static let notifInteraction          = "interactiveNotificationActions"
    static let liveActivityExpanded      = "liveActivityExpandedUI"
    
    // Safari
    static let safariStartPage           = "safariStartPageRedesign"
    static let safariTabGroups           = "safariTabGroupsSync"
    static let safariWebApp              = "safariAddToHomeAsWebApp"
    static let safariReader              = "safariReaderImproved"
    static let safariTranslation         = "safariPageTranslation"
    
    // Siri & AI
    static let siriPersonality           = "siriPersonalityV2"
    static let siriAppIntents            = "siriAppIntentsExpanded"
    static let siriOnDeviceGPT           = "siriOnDeviceGPT"
    static let writingTools              = "writingToolsEnabled"
    static let priorityNotifs            = "priorityNotificationsAI"
    static let smartReply                = "smartReplyExpanded"
    
    // App Switcher
    static let appSwitcherGrid           = "appSwitcherGrid"
    static let appSwitcherSearch         = "appSwitcherSearch"
    static let recentAppsBar             = "recentAppsBarEnabled"
    
    // Multitasking
    static let splitViewEnhanced         = "splitViewEnhanced"
    static let slideOverExpanded         = "slideOverExpanded"
    
    // Dynamic Island
    static let diCompactMode             = "dynamicIslandCompactMode"
    static let diSportsLiveActivity      = "dynamicIslandSportsCard"
    static let diMusicExpanded           = "dynamicIslandMusicExpanded"
    static let diTimerExpanded           = "dynamicIslandTimerExpanded"
    static let diCallUI                  = "dynamicIslandCallUINew"
    
    // Experimental / Unreleased
    static let freeformAutoLayout        = "freeformAutoLayoutEngine"
    static let healthMindfulness         = "healthMindfulnessV2"
    static let walletRedesign            = "walletRedesign"
    static let mapsOfflineEnhanced       = "mapsOfflineEnhanced"
    static let weatherAI                 = "weatherAIInsights"
    static let messagingPollsReactions   = "messagingPollsAndReactions"
    static let facetimeFilters           = "facetimeFiltersExpanded"
    static let calendarSmartScheduling   = "calendarSmartScheduling"
    static let remindersNaturalLanguage  = "remindersNLParsing"
}

// MARK: - Main View

struct FeatureFlagsView: View {
    @EnvironmentObject var ffManager: FeatureFlagManager
    @State private var searchText = ""
    @State private var selectedFilter: FFFilter = .all
    
    enum FFFilter: String, CaseIterable {
        case all         = "All"
        case ui          = "UI"
        case ai          = "AI"
        case apps        = "Apps"
        case island      = "Dynamic Island"
        case experimental = "Experimental"
    }
    
    var body: some View {
        List {
            
            // MARK: Header Info
            Section {
                HStack(spacing: 12) {
                    Image(systemName: "flag.fill")
                        .font(.title)
                        .foregroundColor(.orange)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Feature Flags")
                            .font(.headline)
                        Text("Toggle experimental and unreleased iOS features. Some require specific iOS versions.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }
            
            // MARK: Filter Chips
            Section {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(FFFilter.allCases, id: \.self) { filter in
                            FilterChip(title: filter.rawValue, isSelected: selectedFilter == filter) {
                                selectedFilter = filter
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            
            // MARK: Lock Screen
            if [.all, .ui].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "lock.fill", iconColor: .blue,
                        title: "Lock Screen Clock Animation",
                        subtitle: "Animated clock transition when waking the device",
                        binding: $ffManager.lockScreenClockAnimation,
                        badge: "iOS 17+"
                    )
                    FFToggleRow(
                        icon: "doc.on.doc.fill", iconColor: .indigo,
                        title: "Duplicate Lock Screen",
                        subtitle: "Enable the lock screen duplication / quick switch button",
                        binding: $ffManager.lockScreenDuplicate,
                        badge: "iOS 17+"
                    )
                    FFToggleRow(
                        icon: "circle.grid.2x2.fill", iconColor: .cyan,
                        title: "Lock Screen Page Dots",
                        subtitle: "Show page dots at the bottom of the lock screen",
                        binding: $ffManager.lockScreenPageDots
                    )
                    FFToggleRow(
                        icon: "livephoto.badge.automatic", iconColor: .orange,
                        title: "Enhanced Live Activities",
                        subtitle: "New expanded Live Activity layout on lock screen",
                        binding: $ffManager.lockScreenLiveActivities
                    )
                    FFToggleRow(
                        icon: "widget.small.badge.plus", iconColor: .purple,
                        title: "Full Lock Screen Widgets",
                        subtitle: "Allow more widget placements on the lock screen",
                        binding: $ffManager.lockScreenWidgets
                    )
                    FFToggleRow(
                        icon: "square.stack.fill", iconColor: .blue,
                        title: "Notification Stacking",
                        subtitle: "Stack and collapse notification groups on lock screen",
                        binding: $ffManager.lockScreenNotifStack
                    )
                    FFToggleRow(
                        icon: "hand.raised.fill", iconColor: .red,
                        title: "Lock Screen Privacy Options",
                        subtitle: "New per-app privacy controls on lock screen",
                        binding: $ffManager.lockScreenPrivacyOptions
                    )
                } header: {
                    FFSectionHeader(icon: "lock.fill", title: "Lock Screen")
                }
            }
            
            // MARK: Home Screen
            if [.all, .ui].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "paintpalette.fill", iconColor: .pink,
                        title: "Home Screen Tinting",
                        subtitle: "Tint app icons to match wallpaper color palette",
                        binding: $ffManager.homeScreenTinting
                    )
                    FFToggleRow(
                        icon: "rectangle.3.group.fill", iconColor: .indigo,
                        title: "Adaptive Icon Shapes",
                        subtitle: "Dynamic icon corner radius based on device",
                        binding: $ffManager.adaptiveIcons
                    )
                    FFToggleRow(
                        icon: "magnifyingglass", iconColor: .gray,
                        title: "Home Screen Search Bar",
                        subtitle: "Always-visible search bar on the home screen",
                        binding: $ffManager.homeScreenSearch
                    )
                    FFToggleRow(
                        icon: "square.stack", iconColor: .orange,
                        title: "Smart Widget Stacks",
                        subtitle: "Intelligent widget rotation based on time and activity",
                        binding: $ffManager.widgetSmartStacks
                    )
                    FFToggleRow(
                        icon: "square.resize", iconColor: .teal,
                        title: "Adjustable Icon Size",
                        subtitle: "Scale icon sizes up or down on the home screen",
                        binding: $ffManager.homeScreenIconSize
                    )
                } header: {
                    FFSectionHeader(icon: "square.grid.3x3.fill", title: "Home Screen")
                }
            }
            
            // MARK: Dynamic Island
            if [.all, .island].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "circle.lefthalf.filled", iconColor: .black,
                        title: "Dynamic Island Compact Mode",
                        subtitle: "Denser, more compact Dynamic Island notifications",
                        binding: $ffManager.diCompactMode
                    )
                    FFToggleRow(
                        icon: "sportscourt.fill", iconColor: .green,
                        title: "Sports Live Activity Card",
                        subtitle: "Live sports scores displayed in Dynamic Island",
                        binding: $ffManager.diSportsLiveActivity
                    )
                    FFToggleRow(
                        icon: "music.note", iconColor: .pink,
                        title: "Music Expanded View",
                        subtitle: "Show album art and lyrics in expanded Dynamic Island",
                        binding: $ffManager.diMusicExpanded
                    )
                    FFToggleRow(
                        icon: "timer", iconColor: .orange,
                        title: "Timer Expanded Countdown",
                        subtitle: "Show a visual countdown ring in Dynamic Island",
                        binding: $ffManager.diTimerExpanded
                    )
                    FFToggleRow(
                        icon: "phone.fill", iconColor: .green,
                        title: "New Call UI in Island",
                        subtitle: "Redesigned incoming call notification in Dynamic Island",
                        binding: $ffManager.diCallUI
                    )
                } header: {
                    FFSectionHeader(icon: "circle.lefthalf.filled", title: "Dynamic Island")
                }
            }
            
            // MARK: Photos
            if [.all, .apps].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "photo.fill", iconColor: .blue,
                        title: "Old Photos UI",
                        subtitle: "Revert to the pre-iOS 18 Photos app layout",
                        binding: $ffManager.oldPhotoUI,
                        badge: "iOS 18 only"
                    )
                    FFToggleRow(
                        icon: "sparkle.magnifyingglass", iconColor: .purple,
                        title: "Improved Photo Search",
                        subtitle: "Enhanced natural language photo search",
                        binding: $ffManager.photosSearchImproved
                    )
                    FFToggleRow(
                        icon: "memories", iconColor: .pink,
                        title: "Enhanced Memories",
                        subtitle: "AI-curated photo memory creation improvements",
                        binding: $ffManager.photoMemoriesEnhanced
                    )
                    FFToggleRow(
                        icon: "livephoto", iconColor: .cyan,
                        title: "Cinematic Wallpaper",
                        subtitle: "Use Cinematic Mode video as Live Wallpaper",
                        binding: $ffManager.photoCinematicWallpaper
                    )
                } header: {
                    FFSectionHeader(icon: "photo.fill", title: "Photos")
                }
            }
            
            // MARK: Keyboard
            if [.all, .ui].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "keyboard.fill", iconColor: .gray,
                        title: "Adaptive Keyboard Layout",
                        subtitle: "Keyboard adapts layout based on app context",
                        binding: $ffManager.adaptiveKeyboard
                    )
                    FFToggleRow(
                        icon: "hand.tap", iconColor: .blue,
                        title: "New Keyboard Haptics",
                        subtitle: "Redesigned per-key haptic feedback patterns",
                        binding: $ffManager.keyboardHaptics
                    )
                    FFToggleRow(
                        icon: "brain.head.profile", iconColor: .purple,
                        title: "On-Device Predictive Input",
                        subtitle: "Enhanced neural network-based next word prediction",
                        binding: $ffManager.predictiveKeyboard
                    )
                    FFToggleRow(
                        icon: "waveform.and.mic", iconColor: .orange,
                        title: "Improved Voice Dictation",
                        subtitle: "New on-device speech-to-text model",
                        binding: $ffManager.keyboardVoiceDictation
                    )
                } header: {
                    FFSectionHeader(icon: "keyboard.fill", title: "Keyboard")
                }
            }
            
            // MARK: Siri & AI
            if [.all, .ai].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "sparkles", iconColor: .purple,
                        title: "Siri Personality V2",
                        subtitle: "New conversational personality and response style for Siri",
                        binding: $ffManager.siriPersonalityV2
                    )
                    FFToggleRow(
                        icon: "app.badge.checkmark.fill", iconColor: .blue,
                        title: "Expanded Siri App Intents",
                        subtitle: "Siri can control more in-app actions and flows",
                        binding: $ffManager.siriAppIntentsExpanded
                    )
                    FFToggleRow(
                        icon: "brain.fill", iconColor: .indigo,
                        title: "On-Device LLM",
                        subtitle: "Enable on-device large language model for Siri",
                        binding: $ffManager.siriOnDeviceGPT
                    )
                    FFToggleRow(
                        icon: "pencil.and.outline", iconColor: .orange,
                        title: "Writing Tools",
                        subtitle: "AI writing, rewrite, proofreading and summarize tools",
                        binding: $ffManager.writingTools
                    )
                    FFToggleRow(
                        icon: "bell.badge.fill", iconColor: .red,
                        title: "Priority Notifications",
                        subtitle: "AI-ranked important notifications at the top",
                        binding: $ffManager.priorityNotificationsAI
                    )
                    FFToggleRow(
                        icon: "arrow.uturn.left.circle.fill", iconColor: .green,
                        title: "Expanded Smart Reply",
                        subtitle: "AI-suggested replies across more apps",
                        binding: $ffManager.smartReplyExpanded
                    )
                } header: {
                    FFSectionHeader(icon: "sparkles", title: "Siri & AI")
                }
            }
            
            // MARK: Notifications
            if [.all, .ui].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "bell.and.waves.left.and.right.fill", iconColor: .red,
                        title: "Notification Grouping by App",
                        subtitle: "Auto-group notifications from the same app",
                        binding: $ffManager.notifGroupingByApp
                    )
                    FFToggleRow(
                        icon: "rectangle.expand.diagonal", iconColor: .blue,
                        title: "Inline Notification Preview",
                        subtitle: "Expanded preview directly in notification banner",
                        binding: $ffManager.inlineNotifPreview
                    )
                    FFToggleRow(
                        icon: "dot.circle.and.hand.point.up.left.fill", iconColor: .purple,
                        title: "Interactive Notification Actions",
                        subtitle: "Perform actions directly from expanded notifications",
                        binding: $ffManager.interactiveNotifActions
                    )
                } header: {
                    FFSectionHeader(icon: "bell.fill", title: "Notifications")
                }
            }
            
            // MARK: Safari
            if [.all, .apps].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "safari.fill", iconColor: .blue,
                        title: "Safari Start Page Redesign",
                        subtitle: "New layout and customization for Safari's start page",
                        binding: $ffManager.safariStartPageRedesign
                    )
                    FFToggleRow(
                        icon: "folder.fill", iconColor: .orange,
                        title: "Tab Group Sync",
                        subtitle: "Sync Safari tab groups across all your Apple devices",
                        binding: $ffManager.safariTabGroupsSync
                    )
                    FFToggleRow(
                        icon: "doc.badge.plus", iconColor: .cyan,
                        title: "Web App Home Screen Add",
                        subtitle: "Enhanced 'Add to Home Screen' with full PWA support",
                        binding: $ffManager.safariAddToHome
                    )
                    FFToggleRow(
                        icon: "doc.plaintext.fill", iconColor: .gray,
                        title: "Improved Reader Mode",
                        subtitle: "AI-enhanced article summarization in Reader",
                        binding: $ffManager.safariReaderImproved
                    )
                    FFToggleRow(
                        icon: "globe", iconColor: .green,
                        title: "Instant Page Translation",
                        subtitle: "On-device page translation with improved accuracy",
                        binding: $ffManager.safariPageTranslation
                    )
                } header: {
                    FFSectionHeader(icon: "safari.fill", title: "Safari")
                }
            }
            
            // MARK: App Switcher
            if [.all, .ui].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "square.grid.2x2.fill", iconColor: .indigo,
                        title: "Grid App Switcher",
                        subtitle: "Switch to a grid layout in the multitasking app switcher",
                        binding: $ffManager.appSwitcherGrid
                    )
                    FFToggleRow(
                        icon: "magnifyingglass.circle.fill", iconColor: .blue,
                        title: "App Switcher Search",
                        subtitle: "Search for open apps from the app switcher",
                        binding: $ffManager.appSwitcherSearch
                    )
                    FFToggleRow(
                        icon: "rectangle.fill.on.rectangle.fill", iconColor: .teal,
                        title: "Recent Apps Bar",
                        subtitle: "Persistent recent apps bar above the dock",
                        binding: $ffManager.recentAppsBar
                    )
                } header: {
                    FFSectionHeader(icon: "square.grid.2x2.fill", title: "App Switcher")
                }
            }
            
            // MARK: Experimental
            if [.all, .experimental].contains(selectedFilter) {
                Section {
                    FFToggleRow(
                        icon: "scribble.variable", iconColor: .orange,
                        title: "Freeform Auto Layout",
                        subtitle: "New intelligent auto-arrange engine in Freeform",
                        binding: $ffManager.freeformAutoLayout,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "heart.fill", iconColor: .red,
                        title: "Health Mindfulness V2",
                        subtitle: "Redesigned mindfulness and mental health tracking",
                        binding: $ffManager.healthMindfulnessV2,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "wallet.pass.fill", iconColor: .black,
                        title: "Wallet Redesign",
                        subtitle: "New Wallet app layout with improved card management",
                        binding: $ffManager.walletRedesign,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "map.fill", iconColor: .green,
                        title: "Enhanced Offline Maps",
                        subtitle: "Better offline map downloads with 3D terrain",
                        binding: $ffManager.mapsOfflineEnhanced,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "cloud.sun.fill", iconColor: .cyan,
                        title: "Weather AI Insights",
                        subtitle: "AI-generated personalized weather summaries",
                        binding: $ffManager.weatherAIInsights,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "bubble.left.and.exclamationmark.bubble.right.fill", iconColor: .green,
                        title: "Messages Polls & Reactions",
                        subtitle: "Create polls and emoji reaction threads in Messages",
                        binding: $ffManager.messagingPollsReactions,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "camera.filters", iconColor: .purple,
                        title: "FaceTime Filters Expanded",
                        subtitle: "More real-time video filter effects in FaceTime",
                        binding: $ffManager.facetimeFiltersExpanded,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "calendar.badge.clock", iconColor: .red,
                        title: "Calendar Smart Scheduling",
                        subtitle: "AI suggests optimal meeting times based on habits",
                        binding: $ffManager.calendarSmartScheduling,
                        badge: "Experimental"
                    )
                    FFToggleRow(
                        icon: "checklist", iconColor: .orange,
                        title: "Reminders Natural Language",
                        subtitle: "Parse reminders with advanced natural language input",
                        binding: $ffManager.remindersNLParsing,
                        badge: "Experimental"
                    )
                } header: {
                    FFSectionHeader(icon: "flask.fill", title: "Experimental (Unreleased)")
                } footer: {
                    Text("Experimental flags are for testing unreleased features. They may crash apps or cause instability.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // MARK: Reset
            Section {
                Button(role: .destructive) {
                    ffManager.resetAll()
                } label: {
                    Label("Reset All Feature Flags", systemImage: "arrow.counterclockwise")
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Feature Flags")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Supporting Views

struct FFSectionHeader: View {
    let icon: String
    let title: String
    var body: some View {
        Label(title, systemImage: icon)
            .font(.footnote.weight(.semibold))
            .textCase(.uppercase)
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.accentColor : Color(.tertiarySystemGroupedBackground))
                .foregroundColor(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct FFToggleRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var binding: Bool
    var badge: String? = nil
    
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
                HStack(spacing: 6) {
                    Text(title).font(.body)
                    if let badge = badge {
                        Text(badge)
                            .font(.caption2).fontWeight(.bold)
                            .padding(.horizontal, 5).padding(.vertical, 2)
                            .background(Color.orange.opacity(0.15))
                            .foregroundColor(.orange)
                            .clipShape(Capsule())
                    }
                }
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
