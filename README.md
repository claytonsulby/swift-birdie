# swift-birdie

A parrot themed SwiftUI iOS app. Record short sounds with the microphone, then tap the bird to play a random recording back, like a parrot repeating you. Recordings are kept in the app's documents folder and can be listed and deleted. Later remade for the web in [react-birdie](https://github.com/claytonsulby/react-birdie).

Active: 2020 to 2026.

## What's here

| Path | What it is |
| --- | --- |
| `birddad/ContentView.swift`, `RecordView.swift` | Main screen with the bird and the record button |
| `birddad/RecordingViewController.swift`, `RecordingButton.swift` | `AVAudioRecorder` recording, wrapped for SwiftUI |
| `birddad/AudioModel.swift`, `RecordingModel.swift`, `DataModel.swift` | Playback of a random recording and file handling |
| `birddad/RecordingsList.swift` | List of saved recordings with delete |

To run it, open `birddad.xcodeproj` in Xcode and run the `birddad` scheme on an iPhone (recording needs a microphone).

## Status

Archived in December 2026 in a repo cleanup.
