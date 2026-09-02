//
//  VisionnageFormView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-09-01.
//

import SwiftUI

struct VisionnageFormView: View {
    @State private var note = 0
    @State private var commentaire = ""
    @State private var dateVue = Date()
    var body: some View {
        
        NavigationStack {
            Form {
                Section("Note") {
                    HStack {
                        ForEach(1...5, id: \.self) { index in
                            Image(systemName: index <= note ? "star.fill" : "star")
                                .foregroundStyle(.yellow)
                                .font(.title2)
                                .onTapGesture {
                                    note = index
                                }
                        }
                    }
                }
                
                Section("Commentaire") {
                    TextField("Ce que vous avez pensé...", text: $commentaire, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                
                Section("Date de visionnage") {
                    DatePicker("Date", selection: $dateVue, displayedComponents: .date)
                }
            }
            .navigationTitle("Nouveau visionnage")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") {
                        
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Ajouter") {
                        
                    }
                    .disabled(commentaire.isEmpty)
                }
            }
        }
        
    }
}

#Preview {
    VisionnageFormView()
}
