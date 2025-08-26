//
//  Movie.swift
//  practice-viper-uikit
//
//  Created by Олег Дмитриев on 26.08.2025.
//

import Foundation

struct Movie: Identifiable {
    var id = UUID()
    let title: String
    let description: String
}
