//
//  VisionnageFormView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-09-01.
//

import SwiftUI
import CoreData

struct VisionnageFormView: View {
    private let film: FilmObject?
    private let visionnage: VisionnageEntity?
    
    @State private var note: Int
    @State private var commentaire: String
    @State private var dateVue: Date
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.managedObjectContext) private var viewContext
    
    
    init(film: FilmObject) {
        self.film = film
        self.visionnage = nil
        _note = State(initialValue: 0)
        _commentaire = State(initialValue: "")
        _dateVue = State(initialValue: Date())
    }
    
    
    init(visionnage: VisionnageEntity) {
        self.film = nil
        self.visionnage = visionnage
        _note = State(initialValue: Int(visionnage.note))
        _commentaire = State(initialValue: visionnage.commentaire ?? "")
        _dateVue = State(initialValue: visionnage.dateVue ?? Date())
    }
    
    private var estModification: Bool { visionnage != nil }
    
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
            .navigationTitle(estModification ? "Modifier le visionnage" : "Nouveau visionnage")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button(estModification ? "Enregistrer" : "Ajouter") {
                        enregistrer()
                    }
                    .disabled(commentaire.isEmpty)
                }
            }
        }
    }
    
    private func enregistrer() {
        let vm = VisionnageViewModel(context: viewContext)
        
        if let visionnage {
            vm.modifierVisionnage(visionnage, note: note, commentaire: commentaire, dateVue: dateVue)
        } else if let film {
            vm.ajouterVisionnage(pour: film, note: note, commentaire: commentaire, dateVue: dateVue)
        }
        
        dismiss()
    }
}

#Preview {
    VisionnageFormView(film: FilmObject(
        id: 1, title: "Inception", overview: "...",
        posterPath: nil, releaseDate: "2010-07-15", voteAverage: 8.4
    ))
}
