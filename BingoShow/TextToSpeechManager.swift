import AVFoundation

class TextToSpeechManager: NSObject, AVSpeechSynthesizerDelegate {
    private let speechSynthesizer = AVSpeechSynthesizer()

    override init() {
        super.init()
        speechSynthesizer.delegate = self
        // Optional: Configure the audio session for playback
        setupAudioSession()
    }

    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default, options: [.allowBluetooth])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio Session error: \(error.localizedDescription)")
        }
    }

    /// Converts the provided text string into spoken audio.
    func speakText(_ text: String) {
        let speechUtterance = AVSpeechUtterance(string: text)
        
        // Optional: Customize speech parameters
        speechUtterance.rate = AVSpeechUtteranceDefaultSpeechRate // Adjust speech rate
        speechUtterance.pitchMultiplier = 1.0                     // Adjust pitch
        speechUtterance.volume = 0.9                              // Adjust volume (0.0 to 1.0)
        
        // Optional: Choose a specific voice (e.g., American English)
        if let voice = AVSpeechSynthesisVoice(language: "pt-BR") {
            speechUtterance.voice = voice
        }

        // Start speaking the utterance
        speechSynthesizer.speak(speechUtterance)
    }

    // MARK: - AVSpeechSynthesizerDelegate (Optional)
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didStart utterance: AVSpeechUtterance) {
        print("Started speaking")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        print("Finished speaking")
    }
}
