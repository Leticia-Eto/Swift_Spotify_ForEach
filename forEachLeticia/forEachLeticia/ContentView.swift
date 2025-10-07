//
//  ContentView.swift
//  forEachLeticia
//
//  Created by COTEMIG on 07/10/25.
//

import SwiftUI

struct ContentView: View {
    @State var showModal = false
    var body: some View {
        VStack {
            List{
                
            
            ForEach(musicList){
                music in MusicCard(music:music)
            }
            }
            ZStack{
                Rectangle()
                Image(systemName: "play.fill").foregroundColor(.white)
            }.frame(height:100)
                .onTapGesture {
                    showModal = true
                }.sheet(isPresented:$showModal){
                    Color.indigo
                }
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
