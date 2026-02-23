//
//  DataModel.swift
//  birddad
//
//  Created by Clayton Sulby on 12/4/20.
//

import Foundation

class DataModel : ObservableObject {
    
    static let shared = DataModel()
    
    var fileManager:FileManager
    var documentsURL:URL
    @Published var fileURLs:[URL]?
    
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
