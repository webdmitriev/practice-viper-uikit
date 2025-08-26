//
//  MovieListRouter.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import UIKit

class MovieListRouter: MovieListRouterInput {
    weak var controller: UIViewController?
    
    func navigateToDetail(for movie: Movie) {
        let alert = UIAlertController(title: movie.title, message: movie.description, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        controller?.present(alert, animated: true)
        
        // or
        //controller?.navigationController?.pushViewController(UIViewController(), animated: true)
    }
}
