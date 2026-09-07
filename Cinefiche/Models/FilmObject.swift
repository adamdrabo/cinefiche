//
//  Film.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import Foundation

struct FilmObject: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let releaseDate: String
    let voteAverage: Double
    
    enum CodingKeys: String, CodingKey {
        case posterPath = "poster_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case id, title, overview
    }
}

struct FilmResponse: Codable {
    let results: [FilmObject]
}



extension FilmObject {
    init(from entity: FilmEntity) {
        id = Int(entity.id)
        title = entity.title ?? ""
        overview = ""
        posterPath = entity.posterPath
        releaseDate = ""
        voteAverage = 0
    }
}
