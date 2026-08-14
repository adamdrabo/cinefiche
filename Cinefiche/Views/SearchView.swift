//
//  SearchView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import SwiftUI

struct SearchView: View {
    
    @State private var search = ""
    
    var filterFilms: [Film] {
        
        if search.isEmpty {
            return filmsMock
        } else {
            return filmsMock.filter{ film in film.title.lowercased().contains(search.lowercased()) }
        }
    }
    
    var body: some View {
        List(filterFilms) { film in
            
            HStack {
                
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.gray)
                        .frame(width: 60, height: 90)
                        
                    
                    Image(systemName: "film.circle.fill")
                        .font(.largeTitle)
                }
                
                VStack(alignment: .leading) {
                    
                    Text(film.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    HStack {
                        
                        Text(film.year)
                            .font(.title3)
                            .fontWeight(.light)
                            .foregroundStyle(.gray)
                        
                        Text(".")
                            .font(.caption)
                            .fontWeight(.regular)
                            .foregroundStyle(.gray)
                        
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundStyle(.yellow)
                        
                        
                        Text(String(format: "%.1f", film.note))
                            .font(.title3)
                            .fontWeight(.light)
                            .foregroundStyle(.gray)
                    }
                    
                }

            }
        }
            .navigationTitle("Recherche")
            .searchable(text: $search, prompt: "Rechercher un film")
        
      
    }
}

#Preview {
    SearchView()
}
