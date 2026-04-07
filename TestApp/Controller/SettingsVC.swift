//
//  SettingsVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit
import StoreKit
import SafariServices

class SettingsVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
    }
    
    @IBAction func settingsButtonsTapped(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            if let url = URL(string: "https://www.chess.com") {
                let safariVC = SFSafariViewController(url: url)
                present(safariVC, animated: true)            }
        case 1:
            if let url = URL(string: "https://www.figma.com") {
                let safariVC = SFSafariViewController(url: url)
                present(safariVC, animated: true)            }
        case 2:
            if let url = URL(string: "https://developer.apple.com/documentation/") {
                let safariVC = SFSafariViewController(url: url)
                present(safariVC, animated: true)            }
        case 3:
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                SKStoreReviewController.requestReview(in: windowScene)
            }
        default:
            break
        }
    }
}
