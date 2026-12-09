import SwiftUI

struct InfoSheet: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    VStack(alignment: .leading, spacing: 20) {
                        Text("What if iOS had a menu bar like macOS and iPadOS? This demo app brings that idea to iOS, in the form of the app menu. In this demo, the menu is accessed via a button in the toolbar—that won’t be there in the full version, but where that menu appears will be, including its positioning on the iPhone Duo’s various orientations. The iPhone SE (2nd & 3rd generations) were even set to have their button be in the middle.")
                        Text("The other thing this app can’t do is show the current app’s name. This will be shown briefly when launching an app in place of the time on notch and Dynamic Island iPhones, or always in the status bar on iPhone Duo and SE. On Duo, it will be shown at the bottom of the status bar and on SE, it’ll be shown alongside the time, centered in the status bar. Tapping the time or the app name will open the menu shown in this demo.")
                        Image("SEStatus")
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        Text("Display on iPhone SE (2nd & 3rd generations)")
                            .font(.caption) .foregroundStyle(.secondary)
                        
                        Image("17eStatus")
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        Text("Display on iPhone 17e and other notch iPhones")
                            .font(.caption) .foregroundStyle(.secondary)
                        
                        Image("18PStatus")
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        Text("Display on iPhone 18 Pro and other iPhones with the Dynamic Island")
                            .font(.caption) .foregroundStyle(.secondary)
                        
                        Image("DuoVerticalStatus")
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        Text("Display on iPhone Duo's vertical status bar")
                            .font(.caption) .foregroundStyle(.secondary)
                        
                        Image("DuoHorizontalStatus")
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        Text("Display on iPhone Duo's horizontal status bar")
                            .font(.caption) .foregroundStyle(.secondary)
                        
                        Text("While screen recording, screen mirroring, having navigation active, or having a Live Activity on iPhones with the Dynamic Island, tapping the time will do the normal action, and holding it opens the app menu. If the status bar is hidden, tapping twice where the time or app name usually is will open the app menu. On first tap, a glass background appears, and tapping again opens the menu. Again, these features aren’t available in this demo.")
                        
                        Image("iPhoneClick")
                            .resizable()
                            .scaledToFit()
                        
                        Text("With this concept, this app menu and iPadOS’s menu bar will be expanded to be closer to macOS’s menu bar, allowing for custom menu bar options. The menu shown in the Empty Bar tab will be the default when on the lock screen, on the Home Screen, in an app that hasn’t set up its app menu, or in any other situation where you aren’t in an app. The version of the menu shown in the Populated Bar tab is an example of an app that has set up its bar with custom controls, in this case, Notes. Also with this future iOS release comes app windowing, hence why there’s a Window menu. ")
                        Text("iPadOS with windowing mode off will follow the same behavior as iOS, but they will access their app menu the same way iPhone SE and Duo do, by tapping the current app name. ")
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Other edge cases include:")
                        BulletRow("Opening the app menu will not hide high-level system elements like the app switcher or keyboard")
                        BulletRow("When iPhone is locked, the app menu cannot be opened. If iPhone is unlocked, the app menu can still be opened from the lock screen by tapping the carrier name")
                        BulletRow("iPhone Mirroring on macOS now has a menu bar option to open the app menu on the iPhone")
                        BulletRow("Keyboard, mouse, controllers, VoiceOver, and AssistiveTouch can all interact with or open the app menu")
                        BulletRow("The app menu will not be available on CarPlay or StandBy")
                    }
                    
                }
                .padding()
                .frame(maxWidth: 700)
            }
            .navigationTitle("About this Demo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .close) { dismiss() }
                }
            }
        }
    }
}

struct BulletRow: View {
    let text: LocalizedStringKey
    
    init(_ text: LocalizedStringKey) {
        self.text = text
    }
    
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text("•")
            Text(text)
        }
    }
}
