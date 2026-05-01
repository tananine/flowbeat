import Foundation
import AVFoundation
import SwiftUI
import AppKit
import UniformTypeIdentifiers
internal import Combine
import CoreAudio

class AudioManager: NSObject, ObservableObject, AVAudioPlayerDelegate {
    var player: AVAudioPlayer?
    @Published var isPlaying = false
    @Published var fileName: String = "No file selected"
    @Published var volume: Float = 1.0 {
        didSet {
            player?.volume = volume
        }
    }
    
    override init() {
        super.init()
        setupDeviceChangeListener()
    }
    
    private func setupDeviceChangeListener() {
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultOutputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        
        AudioObjectAddPropertyListenerBlock(UInt32(kAudioObjectSystemObject), &address, nil) { [weak self] (inNumberAddresses, inAddresses) in
            DispatchQueue.main.async {
                self?.pause()
            }
        }
    }
    
    func pause() {
        if player?.isPlaying == true {
            player?.pause()
            isPlaying = false
        }
    }
    
    func selectFile() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.allowedContentTypes = [UTType.audio, UTType.mp3]
        
        if panel.runModal() == .OK {
            if let url = panel.url {
                self.fileName = url.lastPathComponent
                preparePlayer(url: url)
            }
        }
    }
    
    func preparePlayer(url: URL) {
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.delegate = self
            // removed player?.numberOfLoops = -1 so it can auto-stop at the end
            player?.volume = volume
            player?.prepareToPlay()
        } catch {
            print("Error loading audio: \(error)")
        }
    }
    
    func togglePlay() {
        guard let player = player else { return }
        if player.isPlaying {
            player.pause()
            isPlaying = false
        } else {
            player.play()
            isPlaying = true
        }
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        DispatchQueue.main.async {
            self.isPlaying = false
        }
    }
}
