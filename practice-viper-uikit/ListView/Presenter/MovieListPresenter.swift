//
//  MovieListPresenter.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import Foundation

class MovieListPresenter: MovieListViewOutput, MovieListInteractorOutput {
    
    weak var view: MovieListViewInput?
    var router: MovieListRouterInput!
    var interactor: MovieListInteractorInput!
    
    func viewDidLoad() {
        interactor.fetchMovies()
    }
    
    func didSelectMovie(at movie: Movie) {
        router.navigateToDetail(for: movie)
    }
    
    func fetchMovies(_ movies: [Movie]) {
        view?.displayMovies(movies)
    }
    
    
}
