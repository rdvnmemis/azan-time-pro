import Foundation
import AVFoundation

@Observable
final class AudioService {
    private var audioPlayer: AVAudioPlayer?
    var isPlaying = false

    func playAthan() {
        guard let url = Bundle.main.url(forResource: "athan", withExtension: "mp3") else {
            return
        }
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.play()
            isPlaying = true
        } catch {
            isPlaying = false
        }
    }

    func stopAthan() {
        audioPlayer?.stop()
        audioPlayer = nil
        isPlaying = false
    }
}
