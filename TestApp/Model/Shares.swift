//
//  Shares.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

struct Shares {
    let icon: Int64
    let name: String
    let price: Int
    let percentage: Double
    
    static func fetchAllShares() -> [Shares] {
        [
            Shares(icon: 0, name: "Tesla", price: 1000, percentage: 12.11),
            Shares(icon: 1, name: "Apple", price: 780, percentage: 14.41),
            Shares(icon: 2, name: "Samsung", price: 450, percentage: 13.33),
            Shares(icon: 3, name: "MI", price: 130, percentage: 12.23),
            Shares(icon: 4, name: "Lenovo", price: 540, percentage: 11.67),
            Shares(icon: 5, name: "Asus", price: 1230, percentage: 11.23),
            Shares(icon: 6, name: "Google", price: 3290, percentage: 12.98),
            Shares(icon: 7, name: "Amazon", price: 1300, percentage: 11),
            Shares(icon: 8, name: "BMW", price: 56000, percentage: 9.87),
            Shares(icon: 9, name: "Mercedes", price: 56500, percentage: 12.21),
            Shares(icon: 10, name: "Audi", price: 4500, percentage: 10.89),
            Shares(icon: 11, name: "Chevrolet", price: 3200, percentage: 12.21),
            Shares(icon: 12, name: "Toyota", price: 2400, percentage: 11.21),
            Shares(icon: 13, name: "HP", price: 120, percentage: 11.1),
            Shares(icon: 14, name: "Bugatti", price: 13200, percentage: 10.21),
            Shares(icon: 15, name: "Ferarri", price: 10000, percentage: 11.01),
            Shares(icon: 16, name: "Lamborghini", price: 9800, percentage: 14.3),
            Shares(icon: 17, name: "Bitcoin", price: 87000, percentage: 9.81),
            Shares(icon: 18, name: "Ethereum", price: 27000, percentage: 8.21),
            Shares(icon: 19, name: "Netflix", price: 130, percentage: 10.31)
        ]
    }
}
