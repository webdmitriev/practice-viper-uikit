//
//  MovieListInteractor.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import Foundation

class MockMovieListInteractor: MovieListInteractorInput {
    
    weak var presenter: MovieListInteractorOutput?
    
    func fetchMovies() {
        let movies: [Movie] = [
            Movie(title: "The Shawshank Redemption",
                  description: "Two imprisoned men bond over their shared experiences of hardship and eventual redemption."),
            Movie(title: "The Godfather",
                  description: "The story of Vito Corleone, a powerful Italian-American crime family patriarch."),
            Movie(title: "The Godfather: Part II",
                  description: "The sequel to The Godfather, continuing the saga of Vito Corleone's family."),
        ]
        
        presenter?.fetchMovies(movies)
    }
    
    
}


class MovieListInteractor: MovieListInteractorInput {
    
    weak var presenter: MovieListInteractorOutput?
    
    func fetchMovies() {
        //
    }
    
    
}
