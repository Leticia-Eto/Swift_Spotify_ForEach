//
//  MusicData.swift
//  forEachLeticia
//
//  Created by COTEMIG on 07/10/25.
//

import Foundation

struct Album {
    let name: String
    let thumb_url: String
}

struct Music: Identifiable {
    let id = UUID()
    let name: String
    let thumb_url: String
    let artistName: String
}

let musicList: [Music] = [
    Music(
        name: "Blinding Lights",
        thumb_url: "https://link-da-imagem.com/blinding_lights.jpg",
        artistName: "The Weeknd"
    ),
    Music(
        name: "Levitating",
        thumb_url: "https://link-da-imagem.com/levitating.jpg",
        artistName: "Dua Lipa"
    ),
    Music(
        name: "Watermelon Sugar",
        thumb_url: "https://link-da-imagem.com/watermelon_sugar.jpg",
        artistName: "Harry Styles"
    ),
    Music(
        name: "Peaches",
        thumb_url: "https://link-da-imagem.com/peaches.jpg",
        artistName: "Justin Bieber"
    ),
    Music(
        name: "drivers license",
        thumb_url: "https://link-da-imagem.com/drivers_license.jpg",
        artistName: "Olivia Rodrigo"
    )
]
