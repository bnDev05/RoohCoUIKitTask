//
//  RandomizeAlertVC.swift
//  TestApp
//
//  Created by Behruz Norov on 07/04/26.
//

import UIKit

protocol UpdateBankStatusDelegate: AnyObject {
    func piggyBankUpdated()
}

class RandomizeAlertVC: UIViewController {
    @IBOutlet weak var randomizedValue: UILabel!
    
    var calculatedValue: Int?
    weak var delegate: UpdateBankStatusDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let calculatedValue = calculatedValue {
            randomizedValue.text = "\(calculatedValue) $"
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
        
        if let tabBarVC = tabBarController as? TabBarController {
            tabBarVC.tabBar.isHidden = true
            if let tabBarVC = tabBarController as? TabBarController {
                tabBarVC.setCustomTabBarHidden(true)
            }
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        if let tabBarVC = tabBarController as? TabBarController {
            tabBarVC.tabBar.isHidden = false
            if let tabBarVC = tabBarController as? TabBarController {
                tabBarVC.setCustomTabBarHidden(false)
            }
        }
    }
    
    @IBAction func cancelGotTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
    @IBAction func yesGotTapped(_ sender: UIButton) {
        if let calculatedValue = calculatedValue {
            HistoryManager.shared.createHistory(date: Date(), amount: Int16(calculatedValue))
        }
        dismiss(animated: true) {
            self.delegate?.piggyBankUpdated()
        }
    }
}
