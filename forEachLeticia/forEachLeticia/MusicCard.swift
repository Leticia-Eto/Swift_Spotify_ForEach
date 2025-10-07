//
//  MusicCard.swift
//  forEachLeticia
//
//  Created by COTEMIG on 07/10/25.
//

import SwiftUI

struct MusicCard: View {
    let music:Music
    @State var cardOffset = CGSize()
    var body: some View {
        HStack{
            AsyncImage(url:URL (string:music.thumb_url)) {
                Image in
                Image.resizable().frame(width:75,height:75)
            }placeholder:{
                Rectangle().fill(.gray.opacity(0.2)).frame(width:75,height:75)
            }
            
            VStack(alignment:.leading){
                Text(music.name)
                Text(music.artistName).font(.footnote)
            }
        }.offset(cardOffset)
            .gesture(DragGesture()
                .onChanged({dragGesture in self.cardOffset = dragGesture.translation})
                .onEnded({ _ in
                    withAnimation(.spring()){
                        self.cardOffset = CGSize()
                    }
                    
                })
            )
        
    }
}

struct MusicCard_Previews: PreviewProvider {
    static var previews: some View {
        MusicCard(music:Music(name: "Halo", thumb_url: "https://i.scdn.co/image/ab67616d00001e02b4c5982e1b92f97a126fc18c", artistName: "Beyonce"))
    }
}
