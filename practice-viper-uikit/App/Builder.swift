//
//  Builder.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import UIKit

class Builder {
    static func createListView() -> UIViewController {
        let view = MovieViewController()
        let presenter = MovieListPresenter()
        let interactor = MockMovieListInteractor()
        let router = MovieListRouter()
        
        view.output = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        
        interactor.presenter = presenter
        router.controller = view
        
        return view
    }
}
