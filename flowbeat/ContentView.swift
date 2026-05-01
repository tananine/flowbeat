import SwiftUI

struct ContentView: View {
  @ObservedObject var audioManager: AudioManager

  var body: some View {
    VStack(spacing: 15) {
      Text("FlowBeat")
        .font(.headline)

      Text(audioManager.fileName)
        .font(.caption)
        .foregroundColor(.secondary)

      Button(action: audioManager.selectFile) {
        Label("Select MP3", systemImage: "music.note.list")
      }

      Button(action: audioManager.togglePlay) {
        Image(systemName: audioManager.isPlaying ? "pause.fill" : "play.fill")
          .frame(width: 40)
      }

      HStack {
        Image(systemName: "speaker.fill")
          .foregroundColor(.secondary)
        Slider(value: $audioManager.volume, in: 0...1)
        Image(systemName: "speaker.wave.3.fill")
          .foregroundColor(.secondary)
      }
      .padding(.horizontal)

      Divider()

      Button("Quit App") {
        NSApplication.shared.terminate(nil)
      }
      .keyboardShortcut("q")
    }
    .padding()
    .frame(width: 250)
  }
}
