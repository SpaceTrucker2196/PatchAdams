import SwiftUI
import PatchModel

// Patch Adams — the SwiftUI shell. One window, three zones: file tree,
// 2 to 4 patch columns with a comparison panel beneath, findings
// sidebar (docs/spec.md, "User interface"). Phase 2: tree, columns,
// gutters, scroll lock, request panel. Phase 3 adds comparison and
// golden, Phase 4 findings and export.
//
// The shell never calls an engine directly: `SessionController` owns
// the session state and hands immutable results to the views (spec,
// "Technical architecture").

@main
struct PatchAdamsApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @State private var controller = SessionController()
    @State private var updates = UpdateCheck()

    var body: some Scene {
        WindowGroup(id: SessionActions.mainWindowID) {
            MainView(controller: controller, updates: updates)
                .frame(minWidth: 1000, minHeight: 640)
                // A file opened from Finder goes to this window; without
                // this, SwiftUI opens a second one for it (issue #51).
                .handlesExternalEvents(preferring: ["*"], allowing: ["*"])
        }
        .windowResizability(.contentMinSize)
        .commands { SessionCommands(controller: controller) }
        Settings { SettingsView(updates: updates) }
    }
}

/// Sets the Dock icon from the asset catalog at launch. Launched
/// straight from its executable (as the factory and `make` do), the app
/// skips Launch Services and the Dock shows a blank icon (issue #11).
final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationWillFinishLaunching(_ notification: Notification) {
        if let icon = NSImage(named: "AppIcon") { NSApp.applicationIconImage = icon }
    }

    /// A session double-clicked in Finder, dropped on the Dock icon or
    /// picked from Open Recent (issue #51). Without this the app came to
    /// the front and opened nothing.
    func application(_ application: NSApplication, open urls: [URL]) {
        if let url = urls.first(where: { $0.pathExtension == "patchadam" }) { SessionActions.openFromSystem(url) }
    }

    /// One review window: closing it quits, so the app is never left
    /// running with no window, where New Session had nothing to show
    /// its opening screen in (issue #32).
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }

    /// Some launches came up with no window and the app idling (issue
    /// #32, and #8 before it). Check once the scene has had time, and
    /// open the review window if it is missing.
    func applicationDidFinishLaunching(_ notification: Notification) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { SessionActions.ensureMainWindow() }
    }
}

/// Menu bar and keyboard (spec "Keyboard"). Every action is reachable
/// from the menu, so VoiceOver and the keyboard see the same set.
struct SessionCommands: Commands {
    let controller: SessionController
    @Environment(\.openWindow) private var openWindow

    var body: some Commands {
        // Keep SwiftUI's window opener where the app delegate can reach it.
        let _ = SessionActions.storeWindowOpener(openWindow)
        CommandGroup(replacing: .newItem) {
            Button(String(localized: "New Session")) {
                controller.newSession()
                SessionActions.ensureMainWindow()
            }
                .keyboardShortcut("n", modifiers: [.command, .shift])
            Divider()
            Button(String(localized: "Open Base…")) { SessionActions.openBase(controller) }
                .keyboardShortcut("o")
            Button(String(localized: "Add Patches…")) { SessionActions.addPatches(controller) }
                .keyboardShortcut("o", modifiers: [.command, .shift])
            Button(String(localized: "Paste Patch")) { SessionActions.pastePatch(controller) }
                .keyboardShortcut("v", modifiers: [.command, .option])
            Button(String(localized: "Rebuild Base from Patches")) { controller.useSyntheticBase() }
                .disabled(controller.columns.isEmpty)
            Divider()
            Button(String(localized: "Open Session…")) { SessionActions.openSession(controller) }
                .keyboardShortcut("o", modifiers: [.command, .option])
        }
        CommandGroup(replacing: .saveItem) {
            Button(String(localized: "Save Session")) { SessionActions.saveSession(controller, as: false) }
                .keyboardShortcut("s")
                .disabled(!controller.hasSession)
            Button(String(localized: "Save Session As…")) { SessionActions.saveSession(controller, as: true) }
                .keyboardShortcut("s", modifiers: [.command, .shift])
                .disabled(!controller.hasSession)
            Divider()
            Button(String(localized: "Export Markdown…")) { SessionActions.exportMarkdown(controller) }
                .keyboardShortcut("e")
                .disabled(!controller.hasSession)
            Button(String(localized: "Export JSON…")) { SessionActions.exportJSON(controller) }
                .keyboardShortcut("e", modifiers: [.command, .shift])
                .disabled(!controller.hasSession)
            Button(String(localized: "Copy Markdown Write-up")) { controller.copyMarkdown() }
                .keyboardShortcut("e", modifiers: [.command, .option])
                .disabled(!controller.hasSession)
        }
        // Zoom the code in every column (issue #10). Same setting as
        // Settings → Code → Size; ColumnView observes it and re-renders.
        CommandGroup(before: .toolbar) {
            Button(String(localized: "Bigger")) { CodeStyle.zoom(by: 1) }
                .keyboardShortcut("=")   // the ⌘+ key; Shift is not needed
            Button(String(localized: "Smaller")) { CodeStyle.zoom(by: -1) }
                .keyboardShortcut("-")
            Button(String(localized: "Actual Size")) { CodeStyle.resetZoom() }
                .keyboardShortcut("0")
            Divider()
            // Interface scale (issue #29): panels, headers, footers.
            Button(String(localized: "Bigger Interface")) { UIScale.zoom(by: 1) }
                .keyboardShortcut("=", modifiers: [.command, .option])
            Button(String(localized: "Smaller Interface")) { UIScale.zoom(by: -1) }
                .keyboardShortcut("-", modifiers: [.command, .option])
            Button(String(localized: "Actual Interface Size")) { UIScale.reset() }
                .keyboardShortcut("0", modifiers: [.command, .option])
            Divider()
        }
        CommandMenu(String(localized: "Review")) {
            Button(String(localized: "New Finding from Selection")) { controller.newFindingFromSelection() }
                .keyboardShortcut("n")
            Button(String(localized: "Next Finding")) { controller.jumpFinding(forward: true) }
                .keyboardShortcut("}", modifiers: [])
            Button(String(localized: "Previous Finding")) { controller.jumpFinding(forward: false) }
                .keyboardShortcut("{", modifiers: [])
            Divider()
            Button(controller.blind.isOn ? String(localized: "Blind Mode Off") : String(localized: "Blind Mode On")) { controller.toggleBlind() }
                .keyboardShortcut("b", modifiers: [.command, .option])
                .disabled(!controller.hasSession)
            Toggle(String(localized: "Findings Sidebar"), isOn: Binding(get: { controller.showFindings }, set: { controller.showFindings = $0 }))
        }
        CommandGroup(after: .pasteboard) {
            Button(String(localized: "Copy Reference")) { controller.copyReference() }
                .keyboardShortcut("c", modifiers: [.command, .shift])
        }
        CommandMenu(String(localized: "Columns")) {
            ForEach(0..<4, id: \.self) { i in
                Button(String(localized: "Focus Column \(i + 1)")) { controller.focusColumn(index: i) }
                    .keyboardShortcut(KeyEquivalent(Character(String(i + 1))), modifiers: .command)
            }
            Divider()
            ForEach(0..<4, id: \.self) { i in
                Button(String(localized: "Set Column \(i + 1) Golden")) {
                    let visible = controller.visibleColumns
                    if i < visible.count { controller.setGolden(visible[i].id) }
                }
                .keyboardShortcut(KeyEquivalent(Character(String(i + 1))), modifiers: [.command, .shift])
            }
            Divider()
            Button(String(localized: "Pin Selection")) { controller.pinSelection() }
                .keyboardShortcut("p")
            Button(String(localized: "Search All Columns")) { controller.showSearch = true }
                .keyboardShortcut("f")
            Divider()
            Button(String(localized: "Next Hunk")) { controller.jumpHunk(forward: true) }
                .keyboardShortcut("]", modifiers: [])
            Button(String(localized: "Previous Hunk")) { controller.jumpHunk(forward: false) }
                .keyboardShortcut("[", modifiers: [])
            Divider()
            Button(controller.scrollLock ? String(localized: "Scroll Lock Off") : String(localized: "Scroll Lock On")) { controller.scrollLock.toggle() }
                .keyboardShortcut("l")
            Button(controller.showRemovedLines ? String(localized: "Hide Removed Lines") : String(localized: "Show Removed Lines")) { controller.showRemovedLines.toggle() }
                .keyboardShortcut("-", modifiers: [.command, .option])
            Button(controller.showRequestPanel ? String(localized: "Hide Request") : String(localized: "Show Request")) { controller.showRequestPanel.toggle() }
                .keyboardShortcut("r")
            Button(controller.testsOnly ? String(localized: "Show All Files") : String(localized: "Tests Only")) { controller.testsOnly.toggle() }
                .keyboardShortcut("t", modifiers: [.command, .option])
        }
        #if DEBUG
        CommandMenu("Debug") {
            Button("Open Demo Session (kettle × 4)") {
                let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
                controller.openDemoSession(fixtures: (1...4).map { root.appendingPathComponent("Fixtures/patches/kettle-\($0).patch") },
                                           request: "Demo: add a batch endpoint to the kettle service. Four invented patches (kettle-1 … kettle-4), base rebuilt from their hunks. No real code.")
            }
            .keyboardShortcut("d", modifiers: [.command, .option])
        }
        #endif
    }
}
