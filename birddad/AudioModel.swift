//
//  AudioModel.swift
//  birddad
//
//  Created by Clayton Sulby on 11/25/20.
//

import Foundation
import AVFoundation
import UIKit

class AudioModel : NSObject, ObservableObject, AVAudioPlayerDelegate {
    
    static let shared = AudioModel()
    
    @Published var audioPlayer:AVAudioPlayer
    
    @Published var isPlaying:Bool
    @Published var urlPlaying:URL? = nil
    
    var dataModel:DataModel
    @Published var fileURLs:[URL]
    
    override init() {
        
        dataModel = DataModel.shared
        fileURLs = dataModel.fileURLs ?? []
        
        isPlaying = false
        
        audioPlayer = AVAudioPlayer()
        super.init()
        
        audioPlayer.delegate = self
    }
    
    func play() {
        self.isPlaying = true
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: (fileURLs.randomElement() ?? Bundle.main.url(forResource: "test", withExtension: "wav")!))
        } catch {
            print("Cannot play the file")
        }
        
        audioPlayer.play()
        
    }
    
    //TODO: implement stop playing
    
    func play(_ url: URL) {

        self.urlPlaying = url
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
        } catch {
            print("Cannot play the file")
        }
        
        audioPlayer.play()

    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        self.isPlaying = false
        self.urlPlaying = nil
    }

    func delete(url: URL) {
        let fileManager = FileManager.default

        do {
            try fileManager.removeItem(at: url)
        } catch {
            print("Could not clear temp folder: \(error)")
        }
    }
}
