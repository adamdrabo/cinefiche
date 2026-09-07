//
//  FilmDetailView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-27.
//

import SwiftUI
import CoreData

struct FilmDetailView: View {
    let film: FilmObject
    @State private var afficherFormulaire = false
    @State private var visionnageSelectionne: VisionnageEntity?
    @FetchRequest private var visionnages: FetchedResults<VisionnageEntity>
    
    init(film: FilmObject) {
        self.film = film
        _visionnages = FetchRequest<VisionnageEntity>(
            sortDescriptors: [SortDescriptor(\.dateCreation, order: .reverse)],
            predicate: NSPredicate(format: "film.id == %d", film.id)
        )
    }
    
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
                
                Button {
                    afficherFormulaire = true
                } label: {
                    Label("Ajouter un visionnage", systemImage: "plus")
                }
                .buttonStyle(.borderedProminent)
                .tint(.yellow)
                .padding()
                .sheet(isPresented: $afficherFormulaire) {
                    VisionnageFormView(film: film)
                }
            }
            
            if visionnages.isEmpty {
                Text("Aucun visionnage pour ce film")
                    .foregroundStyle(.gray)
            } else {
                VStack(alignment: .leading) {
                    Text("Mes visionnages")
                        .font(.headline)
                    
                    ForEach(visionnages) { visionnage in
                        Button {
                            visionnageSelectionne = visionnage
                        } label: {
                            VStack(alignment: .leading) {
                                Text(visionnage.commentaire ?? "")
                                Text("Note : \(visionnage.note)/5")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                        }
                        .buttonStyle(.plain)
                        .padding(.vertical, 4)
                    }
                }
                .padding()
            }
        }
        .navigationTitle(film.title)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $visionnageSelectionne) { visionnage in
            VisionnageDetailView(visionnage: visionnage)
        }
    }
}
