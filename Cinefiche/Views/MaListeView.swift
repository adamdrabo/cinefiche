//
//  MaListeView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import SwiftUI
import CoreData

struct MaListeView: View {
    @FetchRequest(sortDescriptors: [SortDescriptor(\FilmEntity.title, order: .forward)])
    private var films: FetchedResults<FilmEntity>
    
    let colonnes = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        Group {
            if films.isEmpty {
                Text("Aucun film dans votre liste")
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVGrid(columns: colonnes, spacing: 16) {
                        ForEach(films) { filmEntity in
                            NavigationLink(value: FilmObject(from: filmEntity)) {
                                VStack {
                                    AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(filmEntity.posterPath ?? "")")) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .frame(width: 110, height: 165)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                                    
                                    Text(filmEntity.title ?? "")
                                        .font(.caption)
                                        .lineLimit(1)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Ma liste")
        .navigationDestination(for: FilmObject.self) { film in
            FilmDetailView(film: film)
        }
    }
}

#Preview {
    MaListeView()
}
