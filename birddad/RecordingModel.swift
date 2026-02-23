//
//  RecordingModel.swift
//  birddad
//
//  Created by Clayton Sulby on 11/28/20.
//

import Foundation

class RecordingModel : ObservableObject {
    
    var fileManager:FileManager
    var documentsURL:URL
    var fileURLs:[URL]?
    
    
    init() {
        fileManager = FileManager.default
        documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        do {
            fileURLs = try fileManager.contentsOfDirectory(at: documentsURL, includingPropertiesForKeys: nil)
            // process files
        } catch {
            print("Error while enumerating files \(documentsURL.path): \(error.localizedDescription)")
        }
    }
    
    
}
