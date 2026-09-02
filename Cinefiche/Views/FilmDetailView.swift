//
//  FilmDetailView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-27.
//

import SwiftUI

struct FilmDetailView: View {
    let film: FilmObject
    
    var body: some View {
        
        ScrollView {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(film.posterPath ?? "")")) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 300)
                
                Text(film.title)
                    .font(.title)
                    .fontWeight(.bold)
                
                HStack {
                    Text(film.releaseDate.prefix(4))
                    Image(systemName: "star.fill").foregroundStyle(.yellow)
                    Text(String(format: "%.1f", film.voteAverage))
                }
                .foregroundStyle(.gray)
                
                Text(film.overview)
                    .padding()
            }
        }
        .navigationTitle(film.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}


