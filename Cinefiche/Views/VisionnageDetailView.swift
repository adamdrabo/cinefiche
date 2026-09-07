//
//  VisionnageDetailView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-09-03.
//

import SwiftUI
import CoreData

struct VisionnageDetailView: View {
    @ObservedObject var visionnage: VisionnageEntity
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var afficherAlerteSuppression = false
    @State private var afficherFormulaireModification = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Note") {
                    HStack {
                        ForEach(1...5, id: \.self) { index in
                            Image(systemName: index <= visionnage.note ? "star.fill" : "star")
                                .foregroundStyle(.yellow)
                        }
                        Text("\(visionnage.note) / 5")
                            .foregroundStyle(.gray)
                            .padding(.leading, 8)
                    }
                }
                
                Section("Commentaire") {
                    Text(visionnage.commentaire ?? "")
                }
                
                Section("Date de visionnage") {
                    Text(visionnage.dateVue ?? Date(), style: .date)
                }
                
                Section {
                    Button {
                        afficherFormulaireModification = true
                    } label: {
                        Label("Modifier", systemImage: "pencil")
                    }
                    
                    Button(role: .destructive) {
                        afficherAlerteSuppression = true
                    } label: {
                        Label("Supprimer", systemImage: "trash")
                    }
                }
            }
            .navigationTitle("Visionnage")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("OK") { dismiss() }
                }
            }
            .alert("Supprimer ce visionnage ?", isPresented: $afficherAlerteSuppression) {
                Button("Annuler", role: .cancel) { }
                Button("Supprimer", role: .destructive) {
                    supprimer()
                }
            } message: {
                Text("Cette action est irréversible. Le film restera dans votre liste.")
            }
            .sheet(isPresented: $afficherFormulaireModification) {
                VisionnageFormView(visionnage: visionnage)
            }
        }
    }
    
    private func supprimer() {
        viewContext.delete(visionnage)
        do {
            try viewContext.save()
            dismiss()
        } catch {
            print("Erreur de suppression : \(error.localizedDescription)")
        }
    }
}
