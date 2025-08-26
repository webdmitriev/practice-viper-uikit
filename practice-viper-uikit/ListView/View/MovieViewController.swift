//
//  MovieViewController.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import UIKit

class MovieViewController: UIViewController, MovieListViewInput {
    
    private var movies = [Movie]()
    
    var output: MovieListViewOutput!

    private lazy var tableView: UITableView = {
        $0.delegate = self
        $0.dataSource = self
        $0.register(UITableViewCell.self, forCellReuseIdentifier: "cell01")
        return $0
    }(UITableView(frame: view.frame, style: .plain))
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(tableView)
        
        output.viewDidLoad()
    }

    
    // Methods
    func displayMovies(_ movies: [Movie]) {
        self.movies = movies
        self.tableView.reloadData()
    }
    
    func displayError(_ message: String) {
        print("displayError: \(message)")
    }
    

}

extension MovieViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell01", for: indexPath)
        
        cell.textLabel?.text = movies[indexPath.row].title
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        output.didSelectMovie(at: movies[indexPath.row])
    }
    
}
