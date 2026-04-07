//
//  ViewController.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

class InitialVC: UIViewController {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var eyebrowImage: UIImageView!
    @IBOutlet weak var firstOnbImage: UIImageView!
    @IBOutlet weak var secondOnbLabel: UILabel!
    @IBOutlet weak var loadingLabel: UILabel!
    @IBOutlet weak var thirdOnbStack: UIStackView!
    @IBOutlet weak var continueButton: UIButton!
    
    var loadingTextOptions = ["Loading", "Loading.", "Loading..", "Loading..."]
    var currentLoadingIndex = 0
    var loadingTimer: Timer?
    var isOnb = true
    let main = UIStoryboard(name: "Main", bundle: nil)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        startLoadingAnimation()
    }
    
    @IBAction func continueGotTapped(_ sender: UIButton) {
        if isOnb {
            isOnb = false
            titleLabel.text = """
Take Control
of Your Financial
Journey
"""
            secondOnbLabel.isHidden = true
            thirdOnbStack.isHidden = false
        } else {
            if let vc = main.instantiateViewController(withIdentifier: "SettingAccountVC") as? SettingAccountVC {
                vc.modalPresentationStyle = .fullScreen
                present(vc, animated: true)
            }
        }
    }

    private func startLoadingAnimation() {
        loadingTimer = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(updateLoadingText), userInfo: nil, repeats: true)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) { [weak self] in
            self?.loadingTimer?.invalidate()
            self?.loadingTimer = nil
            self?.continueButton.isHidden = false
            self?.loadingLabel.isHidden = true
            self?.eyebrowImage.isHidden = false
            self?.secondOnbLabel.isHidden = false
            self?.firstOnbImage.isHidden = true
            self?.titleLabel.textAlignment = .left
            self?.titleLabel.text = """
Start Building
Your Financial
Future Today
"""
        }
    }

    @objc private func updateLoadingText() {
        currentLoadingIndex = (currentLoadingIndex + 1) % loadingTextOptions.count
        loadingLabel.text = loadingTextOptions[currentLoadingIndex]
    }
}

