//
//  SettingAccountVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

class SettingAccountVC: UIViewController {
    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var letsGoButton: UIButton!
    @IBOutlet weak var walletView: UIView!
    
    var letsGoButtonBottomConstraint: NSLayoutConstraint!
    var isUpdate: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPlaceholderAppearance()
        setupKeyboardObservers()
        setupButtonConstraints()
        setupTapGesture()
        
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

    @IBAction func letsGoButtonGotClicked(_ sender: UIButton) {
        guard let text = textField.text else { return }
        if text != "" {
            if let value = Int(text) {
                if let isUpdate = isUpdate {
                    UserDataConfiguration.shared.setBalance(newValue: value)
                    navigationController?.popToRootViewController(animated: true)
                } else {
                    UserDataConfiguration.shared.initializeMoney(to: value)
                    let vc = TabBarController()
                    vc.modalPresentationStyle = .fullScreen
                    present(vc, animated: true)
                }
            }
            
        }
    }
    
    func setupPlaceholderAppearance() {
        walletView.layer.cornerRadius = 16
        walletView.layer.borderColor = UIColor.white.cgColor
        walletView.layer.borderWidth = 1.0
        textField.attributedPlaceholder = NSAttributedString(
            string: "0",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor(red: 152/255, green: 152/255, blue: 152/255, alpha: 1)]
        )
        if let isUpdate = isUpdate {
            textField.text = "\(isUpdate)"
        }
    }
    
    func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    func setupButtonConstraints() {
        letsGoButton.translatesAutoresizingMaskIntoConstraints = false
        
        letsGoButtonBottomConstraint = letsGoButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        letsGoButtonBottomConstraint.isActive = true
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
            let keyboardHeight = keyboardFrame.height
            updateButtonConstraint(to: -(keyboardHeight - 5))
        }
    }
    
    @objc func keyboardWillHide(_ notification: Notification) {
        updateButtonConstraint(to: -20)
    }
    
    func updateButtonConstraint(to constant: CGFloat) {
        UIView.animate(withDuration: 0.3) {
            self.letsGoButtonBottomConstraint.constant = constant
            self.view.layoutIfNeeded()
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    
    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard(_:)))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissKeyboard(_ gesture: UITapGestureRecognizer) {
        let tapLocation = gesture.location(in: view)
        
        // Ensure randomizeButton exists and is not nil
        if let button = letsGoButton, button.frame.contains(tapLocation) {
            return // Don't dismiss keyboard if tapping the button
        }
        
        view.endEditing(true)
    }
}
