//
//  MainTabView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-10.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        
            TabView {
                NavigationStack {SearchView()}
                    .tabItem{Label("Recherche", systemImage: "magnifyingglass.circle")}
                
                NavigationStack {MaListeView()}
                    .tabItem{Label("Ma liste", systemImage: "bookmark")}
            }
    }
}

#Preview {
    MainTabView()
}
