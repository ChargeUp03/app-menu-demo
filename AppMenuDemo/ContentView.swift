import SwiftUI
import Playgrounds

struct EmptyBarView: View {
    @State private var topInset: CGFloat = 59
    @State private var hasHinge = false
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @State private var showInfo = false
    @State private var showAbout = false
    var body: some View {
        
        NavigationStack {
            VStack {
                Text("This app is a demo for if iOS had menu bar-style UI--called the app menu. Tap the button on the top left to preview what this looks like. For more info, tap the button below this text. You can also turn your phone or open your iPhone Duo to see how it'll look.")
                    .multilineTextAlignment(.center)
                Divider()
                Text("This screen shows the empty version of the app menu.")
                    .multilineTextAlignment(.center)
                Button("About this Demo") { showInfo = true }
                    .buttonStyle(.glassProminent)
            }
            .padding()
            .sheet(isPresented: $showInfo) { InfoSheet() }
            .sheet(isPresented: $showAbout) { AboutSheet() }
            .toolbar {
                ToolbarItem(placement: isCentered ? .principal : .topBarLeading) {
                    Menu {
                        Section("App Menu") {
                            Menu("Apple Menu", systemImage: "apple.logo") {
                                Button("About this iPhone", systemImage: deviceStyle.iconName) { }
                                Divider()
                                Button("System Settings", systemImage: "gear") { }
                                Divider()
                                Button("Recent Apps", systemImage: "iphone.app.switcher") { }
                                Button("Control Center", systemImage: "switch.2") { }
                                Button("Spotlight", systemImage: "magnifyingglass") { }
                                Divider()
                                Button("Sleep", systemImage: "sleep") { }
                                Button("Power Options" , systemImage: "power", role: .destructive) { }
                            }
                            
                            Menu("App Menu Demo") {
                                Button("About App Menu Demo") { }
                                Button("App Settings", systemImage: "gear") { }
                            }
                            
                            Menu("Edit") {
                                Button("Undo") { }
                                Button("Redo") { }
                                Divider()
                                Button("Cut") { }
                                Button("Copy") { }
                                Button("Paste") { }
                                Button("Paste and Match Style") { }
                                Button("Delete") { }
                                Button("Select All") { }
                                Divider()
                                Menu("Autofill...", systemImage: "rectangle.and.pencil.and.ellipsis") {
                                    Button("Contacts", systemImage: "person.crop.circle") { }
                                    Button("Passwords", systemImage: "key") { }
                                    Button("Credit Cards", systemImage: "creditcard") { }
                                    Divider()
                                    Button("Scan Text", systemImage: "text.viewfinder") { }
                                }
                                Button("Start Dictation", systemImage: "microphone") { }
                                Button("Emojis", systemImage: "face.smiling") { }
                                
                            }
                            
                            Menu("Window") {
                                Button("Enter Windowing Mode", systemImage: "interface.window.stack") { }
                                Menu("Tile Window...", systemImage: "rectangle.split.2x1") {
                                    Button("Top of Screen") { }
                                    Button("Bottom of Screen") { }
                                }
                                Button("Enter Stage Manager", systemImage: "squares.leading.rectangle") { }
                            }
                            
                            Menu("Help") {
                                Button("Tips for your iPhone", systemImage: "lightbulb") { }
                            }
                        }
                    } label: {
                        Image(systemName: "rectangle.expand.diagonal")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("About", systemImage: "info.circle") { showAbout = true }
                }
            }
        }
        
        .onGeometryChange(for: CGFloat.self) { proxy in
            proxy.safeAreaInsets.top
        } action: { newValue in
            print(newValue)
            if newValue > 0 { topInset = newValue }
        }
        .onHingeChange { _, newContext in
            if newContext.hinge != nil { hasHinge = true }
        }
    }
    
    var deviceStyle: DeviceStyle {
        if hasHinge { return .duo }
        if topInset < 30 { return .homeButton }
        if topInset < 55 { return .notch }
        return .dynamicIsland
    }
    
    var isCentered: Bool {
        deviceStyle == .homeButton && verticalSizeClass == .regular
    }
}

//this is the POPULATED view

struct PopulatedBarView: View {
    @State private var topInset: CGFloat = 59
    @State private var hasHinge = false
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @State private var showInfo = false
    @State private var showAbout = false
    var body: some View {
        
        NavigationStack {
            VStack {
                Text("This app is a demo for if iOS had menu bar-style UI--called the app menu. Tap the button on the top left to preview what this looks like. For more info, tap the button below this text. You can also turn your phone or open your iPhone Duo to see how it'll look.")
                    .multilineTextAlignment(.center)
                Divider()
                Text("This screen shows the populated version of the app menu.")
                    .multilineTextAlignment(.center)
                Button("About this Demo") { showInfo = true }
                    .buttonStyle(.glassProminent)
            }
            .padding()
            .sheet(isPresented: $showInfo) { InfoSheet() }
            .sheet(isPresented: $showAbout) { AboutSheet() }
            .toolbar {
                ToolbarItem(placement: isCentered ? .principal : .topBarLeading) {
                    Menu {
                        Section("App Menu") {
                            Menu("Apple Menu", systemImage: "apple.logo") {
                                Button("About this iPhone", systemImage: deviceStyle.iconName) { }
                                Divider()
                                Button("System Settings", systemImage: "gear") { }
                                Divider()
                                Button("Recent Apps", systemImage: "iphone.app.switcher") { }
                                Button("Control Center", systemImage: "switch.2") { }
                                Button("Spotlight", systemImage: "magnifyingglass") { }
                                Divider()
                                Button("Sleep", systemImage: "sleep") { }
                                Button("Power Options", systemImage: "power", role: .destructive) { }
                            }
                            
                            Menu("Notes") {
                                Button("About Notes") { }
                                Button("App Settings", systemImage: "gear") { }
                            }
                            
                            Menu("File") {
                                Button("New Note") { }
                                Button("New Folder") { }
                                Button("New Smart Folder") { }
                                Button("Share", systemImage: "square.and.arrow.up") { }
                                Divider()
                                Menu("Import to...") {
                                    Button("Notes") { }
                                    Button("Markdown") { }
                                }
                                Menu("Export to...") {
                                    Button("PDF") { }
                                    Button("Markdown") { }
                                }
                                Button("Open in Pages") { }
                                Button("Print", systemImage: "printer") { }
                                Divider()
                                Button("Pin Note", systemImage: "pin") { }
                                Button("Lock Note", systemImage: "lock") { }
                                Button("Duplicate Note", systemImage: "plus.square.on.square") { }
                                
                            }
                            
                            Menu("Edit") {
                                Button("Undo") { }
                                Button("Redo") { }
                                Divider()
                                Button("Cut") { }
                                Button("Copy") { }
                                Button("Copy as Markdown") { }
                                Button("Paste") { }
                                Button("Paste and Match Style") { }
                                Button("Paste as Markdown") { }
                                Button("Delete Note") { }
                                Button("Select All") { }
                                Divider()
                                Button("Attach File") { }
                                Button("Add Link") { }
                                Button("Insert Divider Line") { }
                                Button("Record Audio") { }
                                Divider()
                                Menu("Find", systemImage: "magnifyingglass") {
                                    Button("Find...") { }
                                    Button("Find & Replace...") { }
                                }
                                Divider()
                                Menu("Autofill...", systemImage: "rectangle.and.pencil.and.ellipsis") {
                                    Button("Contacts", systemImage: "person.crop.circle") { }
                                    Button("Passwords", systemImage: "key") { }
                                    Button("Credit Cards", systemImage: "creditcard") { }
                                    Divider()
                                    Button("Scan Text", systemImage: "text.viewfinder") { }
                                }
                                Button("Start Dictation", systemImage: "microphone") { }
                                Button("Emojis", systemImage: "face.smiling") { }
                                
                            }
                            
                            Menu("Format") {
                                Menu("Text Styling") {
                                    Button("Heading") { }
                                    Button("Subheading") { }
                                    Button("Body") { }
                                    Button("Monostyled") { }
                                }
                                Menu("Font") {
                                    Button("Show Fonts") { }
                                    Button("Bold") { }
                                    Button("Italic") { }
                                    Button("Underline") { }
                                    Button("Strikthrough") { }
                                    Button("Highlight") { }
                                    Divider()
                                    Button("Bigger") {}
                                    Button("Smaller") {}
                                    Divider()
                                    Button("Copy Style") {}
                                    Button("Paste Style") {}
                                    Button("Remove Style") {}
                                }
                                
                                Menu("Text Positioning") {
                                    Button("Align Left") { }
                                    Button("Align Right") { }
                                    Button("Center") { }
                                    Divider()
                                    Button("Increase Indentation") { }
                                    Button("Decrease Indentation") { }
                                }
                                Menu("List") {
                                    Button("Bulleted List") { }
                                    Button("Dashed List") { }
                                    Button("Numbered List") { }
                                    Divider()
                                    Button("Checklist") { }
                                    Button("Mark as Checked") { }
                                    Button("Check All") { }
                                    Button("Uncheck All") { }
                                    Button("Move Checked to Bottom") { }
                                    Button("Delete Checked") { }
                                }
                                Button("Move Item Up") { }
                                Button("Move Item Down") { }
                                Button("Table") { }
                                Button("Convert to Text") { }
                            }
                            
                            Menu("View") {
                                Menu("View Notes...") {
                                    Button("as List") { }
                                    Button("as Gallery") { }
                                }
                                
                                Menu("Sort By...") {
                                    Button("Default (Date Edited)") { }
                                    Button("Date Edited") { }
                                    Button("Date Created") { }
                                    Button("Title") { }
                                    Divider()
                                    Button("Newest First") { }
                                    Button("Oldest First") { }
                                }
                                Menu("Group By Date...") {
                                    Button("Default (On)") { }
                                    Button("On") { }
                                    Button("Off") { }
                                }
                                Button("View Attachments") { }
                            }
                            
                            Menu("Window") {
                                Button("Enter Windowing Mode", systemImage: "interface.window.stack") { }
                                Menu("Tile Window...", systemImage: "rectangle.split.2x1") {
                                    Button("Top of Screen") { }
                                    Button("Bottom of Screen") { }
                                }
                                Button("Enter Stage Manager", systemImage: "squares.leading.rectangle") { }
                                Button("Open Note in New Window", systemImage: "interface.window.badge.plus") { }
                            }
                            
                            Menu("Help") {
                                Button("Notes Help", systemImage: "lightbulb") { }
                            }
                        }
                    } label: {
                        Image(systemName: "rectangle.expand.diagonal")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("About", systemImage: "info.circle") { showAbout = true }
                }
            }
            
        }
        
        .onGeometryChange(for: CGFloat.self) { proxy in
            proxy.safeAreaInsets.top
        } action: { newValue in
            print(newValue)
            if newValue > 0 { topInset = newValue }
        }
        .onHingeChange { _, newContext in
            if newContext.hinge != nil { hasHinge = true }
        }
    }
    
    var deviceStyle: DeviceStyle {
        if hasHinge { return .duo }
        if topInset < 30 { return .homeButton }
        if topInset < 55 { return .notch }
        return .dynamicIsland
    }
    
    var isCentered: Bool {
        deviceStyle == .homeButton && verticalSizeClass == .regular
    }
}

//this is the tab bar and enum stuff

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Empty Bar", systemImage: "circle.dotted.circle") {
                EmptyBarView()
            }
            Tab("Populated Bar", systemImage: "circle") {
                PopulatedBarView()
            }
        }
    }
}

enum DeviceStyle {
    case homeButton, notch, dynamicIsland, duo
    
    var iconName: String {
        switch self {
        case .homeButton: "iphone.gen1"
        case .notch: "iphone.gen2"
        case .dynamicIsland: "iphone.gen3"
        case .duo: "iphone.duo"
        }
    }
}
