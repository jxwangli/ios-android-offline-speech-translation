import Foundation

enum AppError: LocalizedError {
    case microphonePermissionDenied
    case microphonePermissionRestricted
    case modelDownloadFailed(underlying: Error)
    case modelLoadFailed(underlying: Error)
    case transcriptionFailed(underlying: Error)
    case audioSessionSetupFailed(underlying: Error)
    case noModelSelected
    case modelNotReady
    case audioInterrupted
    case translationUnavailable
    case translationFailed(underlying: Error)
    case ttsFailed(underlying: Error)

    var errorDescription: String? {
        switch self {
        case .microphonePermissionDenied:
            return L("Microphone access was denied. Please enable it in Settings.")
        case .microphonePermissionRestricted:
            return L("Microphone access is restricted on this device.")
        case .modelDownloadFailed(let error):
            return String(format: L("Failed to download the model: %@"), error.localizedDescription)
        case .modelLoadFailed(let error):
            return String(format: L("Failed to load the model: %@"), error.localizedDescription)
        case .transcriptionFailed(let error):
            return String(format: L("Transcription failed: %@"), error.localizedDescription)
        case .audioSessionSetupFailed(let error):
            return String(format: L("Audio session setup failed: %@"), error.localizedDescription)
        case .noModelSelected:
            return L("No transcription model selected.")
        case .modelNotReady:
            return L("The transcription model is not ready yet.")
        case .audioInterrupted:
            return L("Recording was interrupted by another app or phone call.")
        case .translationUnavailable:
            return L("Native translation is unavailable. Requires iOS 18.0+ with the Translation framework.")
        case .translationFailed(let error):
            return String(format: L("Translation failed: %@"), error.localizedDescription)
        case .ttsFailed(let error):
            return String(format: L("Text-to-speech failed: %@"), error.localizedDescription)
        }
    }
}
