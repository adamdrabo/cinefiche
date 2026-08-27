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
        Text(film.title)
    }
}


