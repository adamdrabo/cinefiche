//
//  FilmRow.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-26.
//

import SwiftUI

struct FilmRow: View {
    let film: FilmObject
    var body: some View {
        
        HStack {
            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(film.posterPath ?? "")")) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 60, height: 90)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading) {
                Text(film.title)
                
                HStack {
                    Text(film.releaseDate.prefix(4))
                    
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    
                    Text("\(String(format: "%.1f", film.voteAverage))")
                }
                .font(.subheadline)
                .foregroundStyle(.gray)
            }
        }
    }
}

#Preview {
    FilmRow(film: FilmObject(
        id: 1,
        title: "Inception",
        overview: "Un voleur qui infiltre les rêves...",
        posterPath: nil,
        releaseDate: "2010-07-15",
        voteAverage: 8.4
    ))
}
