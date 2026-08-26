//
//  SearchView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import SwiftUI

struct SearchView: View {
    
    @State private var search = ""
    @State private var viewmodel = SearchViewModel()
    var body: some View {
        
        // Mon textfield doit declenche un appel reseau sur clique bouton
        // Par defaut une vue vide
        // Configuration  à mon goût
            
            VStack {
                TextField("Rechercher (ex: nebula)", text: $search)
                    .padding()
                    .onSubmit {
                        Task{
                            await viewmodel.search(query: search)
                        }
                    }
                
                if viewmodel.isLoading {
                    ProgressView("Recherche en cour...")
                        .progressViewStyle(.circular)
                        .tint(.yellow)
                        .controlSize(.large)
                } else if let error = viewmodel.errorMessage {
                    Text(error).foregroundStyle(.red)
                } else {
                    List(viewmodel.results) { film in
                       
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
                                    Text(film.releaseDate)
                                    
                                    Text("\(film.voteAverage)")
                                }
                            }
                        }
                    }
                }
            }
            .task {
               await viewmodel.loadPopular()
            }
    }
        
}

#Preview {
    SearchView()
}
