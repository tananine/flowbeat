import SwiftUI

@main
struct flowbeatApp: App {
    @StateObject private var audioManager = AudioManager()
    
    var body: some Scene {
        MenuBarExtra("Binaural Player", systemImage: audioManager.isPlaying ? "pause.fill" : "play.fill") {
            ContentView(audioManager: audioManager)
        }
        .menuBarExtraStyle(.window)
    }
}
