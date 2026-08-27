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
    let colonnes = [GridItem (.flexible()), GridItem (.flexible())]
    var body: some View {
        
        // Mon textfield doit declenche un appel reseau sur clique bouton
        // Par defaut une vue vide
        // Configuration  à mon goût
            
            VStack(alignment: .leading, spacing: 0) {
                
                    Text("Rechercher")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundStyle(.yellow)
                        .padding()
                
                
                    TextField("Rechercher (ex: nebula)", text: $search, axis: .vertical)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(Color.black.opacity(0.3))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.yellow, lineWidth: 3)
                            
                        )
                        .padding(.horizontal)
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
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else if let error = viewmodel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    if search.isEmpty {
                        ScrollView {
                            LazyVGrid(columns: colonnes , spacing: 16) {
                                ForEach(viewmodel.results) { film in
                                    NavigationLink(value: film) {
                                        FilmGridCell(film: film)
                                    }
                                }
                            }
                            .padding()
                        }
                    } else {
                        List(viewmodel.results) { film in
                            NavigationLink(value: film) {
                                FilmRow(film: film)
                            }
                           
                        }
                    }
                }
            }
            .task {
               await viewmodel.loadPopular()
            }
            .navigationDestination(for: FilmObject.self) { film in
                FilmDetailView(film: film)
            }
    }
        
}

#Preview {
    SearchView()
}
