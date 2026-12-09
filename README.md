# App Menu Demo
A demo app for iOS that shows what a menu bar could look like on a mobile operating system.

This is a simple app that has a menu and an explanation of the concept. It shows what a menu bar (dubbed the app bar) could look like on iOS.

Available for iOS 27.1 and newer. You'll need to build and run this in a simulated iPhone or on a real iPhone with Developer Mode.

I am not affiliated with Apple in any way. All product names mentioned are trademarks of Apple. Code is © Charge, 2026

<img src="home.png" alt="Home Screen showing app menu" width="300" />
<img src="about.png" alt="About screen" width="300" />

## Full In-App Description
What if iOS had a menu bar like macOS and iPadOS? This demo app brings that idea to iOS, in the form of the app menu. In this demo, the menu is accessed via a button in the toolbar—that won’t be there in the full version, but where that menu appears will be, including its positioning on the iPhone Duo’s various orientations. The iPhone SE (2nd & 3rd generations) were even set to have their button be in the middle.

The other thing this app can’t do is show the current app’s name. This will be shown briefly when launching an app in place of the time on notch and Dynamic Island iPhones, or always in the status bar on iPhone Duo and SE. On Duo, it will be shown at the bottom of the status bar and on SE, it’ll be shown alongside the time, centered in the status bar. Tapping the time or the app name will open the menu shown in this demo.

While screen recording, screen mirroring, having navigation active, or having a Live Activity on iPhones with the Dynamic Island, tapping the time will do the normal action, and holding it opens the app menu. If the status bar is hidden, tapping twice where the time or app name usually is will open the app menu. On first tap, a glass background appears, and tapping again opens the menu. Again, these features aren’t available in this demo.

With this concept, this app menu and iPadOS’s menu bar will be expanded to be closer to macOS’s menu bar, allowing for custom menu bar options. The menu shown in the Empty Bar tab will be the default when on the lock screen, on the Home Screen, in an app that hasn’t set up its app menu, or in any other situation where you aren’t in an app. The version of the menu shown in the Populated Bar tab is an example of an app that has set up its bar with custom controls, in this case, Notes. Also with this future iOS release comes app windowing, hence why there’s a Window menu.

iPadOS with windowing mode off will follow the same behavior as iOS, but they will access their app menu the same way iPhone SE and Duo do, by tapping the current app name.

Other edge cases include:
- Opening the app menu will not hide high-level system elements like the app switcher or keyboard
- When iPhone is locked, the app menu cannot be opened. If iPhone is unlocked, the app menu can still be opened from the lock screen by tapping the carrier name
- iPhone Mirroring on macOS now has a menu bar option to open the app menu on the iPhone
- Keyboard, mouse, controllers, VoiceOver, and AssistiveTouch can all interact with or open the app menu
- The app menu will not be available on CarPlay or StandBy
