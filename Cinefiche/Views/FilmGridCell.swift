//
//  FilmGridCell.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-26.
//

import SwiftUI

struct FilmGridCell: View {
    let film: FilmObject
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(film.posterPath ?? "")")) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 110, height: 165)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Text(film.title)
                .font(.caption)
        }
    }
}

#Preview {
    FilmGridCell(film: FilmObject(
        id: 1,
        title: "Inception",
        overview: "Un voleur qui infiltre les rêves...",
        posterPath: nil,
        releaseDate: "2010-07-15",
        voteAverage: 8.4
    ))
}
