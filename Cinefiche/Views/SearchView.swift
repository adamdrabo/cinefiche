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
            
            HStack {
                
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.gray)
                        .frame(width: 60, height: 90)
                        
                    
                    Image(systemName: "film.circle.fill")
                        .font(.title2)
                        .foregroundStyle(.black)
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
        
      
    }
}

#Preview {
    SearchView()
}
