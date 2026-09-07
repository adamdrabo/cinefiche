//
//  VisionnageViewModel.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-09-03.
//

import Foundation
import CoreData
import Observation

@Observable
class VisionnageViewModel {
    private let context: NSManagedObjectContext
    var errorMessage: String?
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func findFilm(id: Int) -> FilmEntity? {
        let request = FilmEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", id)
        do {
            return try context.fetch(request).first
        } catch {
            errorMessage = "Erreur de recherche : \(error.localizedDescription)"
            return nil
        }
    }
    
    
    func ajouterVisionnage(pour film: FilmObject, note: Int, commentaire: String, dateVue: Date) {
        // 1. Trouver le film, ou le créer (upsert)
        let filmEntity = findFilm(id: film.id) ?? FilmEntity(context: context)
        filmEntity.id = Int64(film.id)
        filmEntity.title = film.title
        filmEntity.posterPath = film.posterPath
        
        // 2. Créer le visionnage
        let visionnage = VisionnageEntity(context: context)
        visionnage.note = Int16(note)
        visionnage.commentaire = commentaire
        visionnage.dateVue = dateVue
        visionnage.dateCreation = Date()
        
        // 3. Lier les deux
        filmEntity.addToVisionnages(visionnage)
        
        // 4. Sauvegarder
        do {
            try context.save()
        } catch {
            errorMessage = "Erreur de sauvegarde : \(error.localizedDescription)"
        }
    }
    
    func modifierVisionnage(_ visionnage: VisionnageEntity, note: Int, commentaire: String, dateVue: Date) {
        visionnage.note = Int16(note)
        visionnage.commentaire = commentaire
        visionnage.dateVue = dateVue
        
        do {
            try context.save()
        } catch {
            errorMessage = "Erreur de modification : \(error.localizedDescription)"
        }
    }
}
