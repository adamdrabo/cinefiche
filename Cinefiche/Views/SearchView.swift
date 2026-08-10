//
//  SearchView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import SwiftUI

struct SearchView: View {
    var body: some View {
        List(filmsMock) { film in
            
            VStack(alignment: .leading) {
                
                Text(film.title)
                    .font(.title)
                    .fontWeight(.bold)
                                    
                HStack {
                    Text(film.year)
                        .font(.title3)
                        .fontWeight(.light)
                        .foregroundStyle(.gray)
                    
                    Text(String(format: "%.1f", film.note))
                        .font(.title3)
                        .fontWeight(.light)
                        .foregroundStyle(.gray)
                }
                
            }
        }
            .navigationTitle("Recherche")
        
      
    }
}

#Preview {
    SearchView()
}
