//
//  SearchViewModel.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-25.
//
import Foundation
import Observation

@Observable
class SearchViewModel {
    private let filmFetch = FilmFetch()
    var results: [FilmObject] = []
    var isLoading = false
    var errorMessage: String?
    
    
    func search(query: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let films = try await filmFetch.searchFilms(search: query)
            results = films
        } catch is URLError{
            errorMessage = "Vérifiez votre connexion."
        } catch is DecodingError {
            errorMessage = "Format de donnees inattendu."
        } catch let error as NetworkError {
            switch error {
            case .invalidResponse:
                errorMessage = "Erreur du serveur."
            case .invalidURL:
                errorMessage = "L'adresse de recherche est invalide."
            }
        } catch {
            errorMessage = "une erreur est survenue."
        }
        isLoading = false
    }
    
    
    func loadPopular() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let films = try await filmFetch.displayPopularMovies()
            results = films
        } catch is URLError {
            errorMessage = "Vérifiez votre connexion."
        } catch is DecodingError {
            errorMessage = "Format de données inattendu."
        } catch let error as NetworkError {
            switch error {
            case .invalidURL:
                errorMessage = "L'adresse de recherche est invalide."
            case .invalidResponse:
                errorMessage = "Erreur du serveur."
            }
        } catch {
            errorMessage = "Une erreur est survenue."
        }
        
        isLoading = false
    }
}
