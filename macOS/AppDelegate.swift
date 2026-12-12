import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApplication.shared.windows.forEach { (window) in
            window.collectionBehavior = .fullScreenNone;
            window.tabbingMode = .disallowed;
            // Paint the title bar area (and any uncovered edges) with the app color.
            window.backgroundColor = NSColor(named: "AppBackgroundColor")
            window.titlebarAppearsTransparent = true
        }
    }
}
