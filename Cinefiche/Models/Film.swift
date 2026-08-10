//
//  Film.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import Foundation

struct Film: Identifiable, Hashable {
    
    let id =  UUID()
    let title: String
    let year: String
    let note: Double
}
