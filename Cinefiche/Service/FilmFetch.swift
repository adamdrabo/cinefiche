//
//  FilmFecth.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-25.
//

import Foundation

struct FilmFetch {
    private let apiKey = "b60fa85e05956fe720b31ba1c677fba3"
    private let service = NetworkService()
    
    func searchFilms(search: String?) async throws -> [FilmObject] {
        
        var components = URLComponents(string:"https://api.themoviedb.org/3/search/movie")!
        
        components.queryItems = [
            URLQueryItem(name: "query", value: search),
            URLQueryItem(name: "api_key", value: apiKey)
        ]
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        let request = URLRequest(url: url)
        
        let response = try await service.fetch(request, as: FilmResponse.self)
        
        return response.results
    }
    
    func displayPopularMovies() async throws -> [FilmObject] {
        var components = URLComponents(string:"https://api.themoviedb.org/3/movie/popular")!
        
        components.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey)
        ]
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        let request = URLRequest(url: url)
        
        let response = try await service.fetch(request, as: FilmResponse.self)

        return response.results

    }
}
