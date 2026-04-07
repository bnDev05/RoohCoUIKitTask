//
//  TabBarVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

final class TabBarController: UITabBarController {

    private let main = UIStoryboard(name: "Main", bundle: nil)

    private let customBar = UIView()
    private let stackView = UIStackView()

    private var buttons: [UIButton] = []

    private let normalImages = ["tab0", "tab1", "tab2", "tab3", "tab4"]
    private let selectedImages = ["tab0s", "tab1s", "tab2s", "tab3s", "tab4s"]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setupViewControllers()
        setupSystemTabBar()
        setupCustomBar()
        updateSelection(selectedIndex: 0)
        selectedIndex = 0
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        tabBar.frame = CGRect(x: 0, y: view.bounds.maxY + 100, width: view.bounds.width, height: 0)
    }

    private func setupSystemTabBar() {
        let appearance = UITabBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = .clear
        appearance.shadowColor = .clear

        tabBar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appearance
        }

        tabBar.isHidden = true
        tabBar.isUserInteractionEnabled = false
    }

    private func setupViewControllers() {
        let firstVC = main.instantiateViewController(identifier: "HomeVC") as! HomeVC
        let secondVC = main.instantiateViewController(identifier: "ProfitabilityVC") as! ProfitabilityVC
        let thirdVC = main.instantiateViewController(identifier: "QuotesVC") as! QuotesVC
        let fourthVC = main.instantiateViewController(identifier: "PiggyBankVC") as! PiggyBankVC
        let fifthVC = main.instantiateViewController(identifier: "SettingsVC") as! SettingsVC

        let firstNavVC = UINavigationController(rootViewController: firstVC)
        let secondNavVC = UINavigationController(rootViewController: secondVC)
        let thirdNavVC = UINavigationController(rootViewController: thirdVC)
        let fourthNavVC = UINavigationController(rootViewController: fourthVC)
        let fifthNavVC = UINavigationController(rootViewController: fifthVC)

        viewControllers = [firstNavVC, secondNavVC, thirdNavVC, fourthNavVC, fifthNavVC]
    }

    private func setupCustomBar() {
        customBar.translatesAutoresizingMaskIntoConstraints = false
        customBar.backgroundColor = MyColors.backBlackColor.color
        customBar.layer.cornerRadius = 20
        customBar.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        customBar.layer.masksToBounds = true

        view.addSubview(customBar)

        NSLayoutConstraint.activate([
            customBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            customBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            customBar.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            customBar.heightAnchor.constraint(equalToConstant: 100)
        ])

        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fillEqually
        stackView.spacing = 0

        customBar.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: customBar.leadingAnchor, constant: 8),
            stackView.trailingAnchor.constraint(equalTo: customBar.trailingAnchor, constant: -8),
            stackView.topAnchor.constraint(equalTo: customBar.topAnchor, constant: 8),
            stackView.bottomAnchor.constraint(equalTo: customBar.safeAreaLayoutGuide.bottomAnchor, constant: -8)
        ])

        for index in 0..<normalImages.count {
            let button = UIButton(type: .custom)
            button.translatesAutoresizingMaskIntoConstraints = false
            button.tag = index

            let image = UIImage(named: normalImages[index])
            button.setImage(image, for: .normal)
            button.imageView?.contentMode = .scaleAspectFit

            button.addTarget(self, action: #selector(tabButtonTapped(_:)), for: .touchUpInside)

            buttons.append(button)
            stackView.addArrangedSubview(button)
        }
    }

    @objc
    private func tabButtonTapped(_ sender: UIButton) {
        let index = sender.tag
        selectedIndex = index
        updateSelection(selectedIndex: index)
    }
    
    func setCustomTabBarHidden(_ hidden: Bool, animated: Bool = false) {
        if animated {
            if hidden {
                UIView.animate(withDuration: 0.25, animations: {
                    self.customBar.alpha = 0
                }) { _ in
                    self.customBar.isHidden = true
                }
            } else {
                customBar.alpha = 0
                customBar.isHidden = false
                UIView.animate(withDuration: 0.25) {
                    self.customBar.alpha = 1
                }
            }
        } else {
            customBar.isHidden = hidden
        }
    }

    private func updateSelection(selectedIndex: Int) {
        for (index, button) in buttons.enumerated() {
            let imageName = index == selectedIndex ? selectedImages[index] : normalImages[index]
            button.setImage(UIImage(named: imageName), for: .normal)
        }
    }
}
