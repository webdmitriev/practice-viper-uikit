//
//  ListProtocols.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import Foundation

// View
protocol MovieListViewInput: AnyObject {
    func displayMovies(_ movies: [Movie])
    func displayError(_ message: String)
}


// Presenter
protocol MovieListViewOutput {
    func viewDidLoad()
    func didSelectMovie(at movie: Movie)
}


// Interactor
protocol MovieListInteractorOutput: AnyObject {
    func fetchMovies(_ movies: [Movie])
    // fetchError
}

protocol MovieListInteractorInput {
    func fetchMovies()
}


// Router
protocol MovieListRouterInput {
    func navigateToDetail(for movie: Movie)
}
