//
//  UserDataConfiguration.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

class UserDataConfiguration {
    static let shared  = UserDataConfiguration()
    let money = "money"
    let quotes = "quotes"
    let defaults = UserDefaults.standard
    
    func initializeMoney(to amount: Int) {
        if defaults.value(forKey: money) == nil {
            defaults.setValue(amount, forKey: money)
        }
        if defaults.value(forKey: quotes) == nil {
            defaults.setValue([] as [Int], forKey: quotes)
        }
    }
    
    func setBalance(newValue: Int) {
        defaults.setValue(newValue, forKey: money)
    }
    
    func fetchBalance() -> Int {
        return defaults.value(forKey: money) as? Int ?? 0
    }
    
    func fetchQuotes() -> [Int] {
        return defaults.value(forKey: quotes) as? [Int] ?? []
    }
    
    func setQuote(array: [Int]) {
        defaults.setValue(array, forKey: quotes)
    }
}
