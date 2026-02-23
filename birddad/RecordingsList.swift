//
//  RecordingsList.swift
//  birddad
//
//  Created by Clayton Sulby on 11/27/20.
//

import SwiftUI

struct RecordingsList: View {
    
    @EnvironmentObject var audioModel:AudioModel
    
    var body: some View {
        List() {
            ForEach(audioModel.fileURLs, id: \.self) { url in //TODO: have the ability to delete items
                HStack{
                    Button(action: {
                        if audioModel.urlPlaying == url {
                            audioModel.audioPlayer.stop()
                            audioModel.urlPlaying = nil
                        } else {
                            audioModel.play(url)
                        }
                        
                    }, label: {
                        Image(systemName: (audioModel.urlPlaying == url ? "stop.fill" : "play.fill")) //FIXME: reset button image when player stops
                    })
                    Text("\(url.absoluteString)") //TODO: display metadata like date and name
                }
            }.onDelete(perform: self.delete)
        }.listStyle(GroupedListStyle())
    }
    
    func delete(at offsets: IndexSet) {

        offsets.forEach ({ index in
            
            audioModel.delete(url: audioModel.fileURLs[index])
        })
        
    }
}

//struct RecordingsList_Previews: PreviewProvider {
//    static var previews: some View {
//        RecordingsList()
//    }
//}
