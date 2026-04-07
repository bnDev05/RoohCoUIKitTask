//
//  PiggyBankVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit
import SnapKit

class PiggyBankVC: UIViewController {
    @IBOutlet weak var historyLabel: UILabel!
    @IBOutlet weak var stackToAddHistory: UIStackView!
    @IBOutlet weak var minView: UIView!
    @IBOutlet weak var maxView: UIView!
    @IBOutlet weak var minTextField: UITextField!
    @IBOutlet weak var maxTextField: UITextField!
    @IBOutlet weak var randomizeButton: UIButton!
    
    var allHistories = HistoryManager.shared.fetchAllHistories()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard(_:)))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
        setupPlaceholderAppearance()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
        for vw in stackToAddHistory.arrangedSubviews {
            vw.removeFromSuperview()
        }
        allHistories = HistoryManager.shared.fetchAllHistories()
        stackToAddHistory.isHidden = allHistories.isEmpty
        historyLabel.isHidden = allHistories.isEmpty
        if !allHistories.isEmpty {
            setupHistory()
        }
    }
    
    @IBAction func randomizeGotClicked(_ sender: UIButton) {
        if let minValue = Int(minTextField.text ?? "0"), minValue > 0,
           let maxValue = Int(maxTextField.text ?? "0"), maxValue > 0{
            if maxValue > minValue {
                let vc = storyboard?.instantiateViewController(withIdentifier: "RandomizeAlertVC") as! RandomizeAlertVC
                vc.delegate = self
                vc.calculatedValue = Int.random(in: minValue...maxValue)
                vc.modalPresentationStyle = .fullScreen
                present(vc, animated: true)
            }
        }
    }
    
    func formatDate(_ date: Date) -> String {
        let calendar = Calendar.current
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        
        return formatter.string(from: date)
    }
    
    func setupPlaceholderAppearance() {
        for vw in [minView, maxView] {
            vw!.layer.cornerRadius = 16
            vw!.layer.borderColor = UIColor.white.cgColor
            vw!.layer.borderWidth = 1.0
        }
        for textField in [minTextField, maxTextField] {
            textField!.attributedPlaceholder = NSAttributedString(
                string: "0",
                attributes: [NSAttributedString.Key.foregroundColor: UIColor(red: 152/255, green: 152/255, blue: 152/255, alpha: 1)]
            )
        }
    }
    
    @objc private func dismissKeyboard(_ gesture: UITapGestureRecognizer) {
        let tapLocation = gesture.location(in: view)
        
        // Ensure randomizeButton exists and is not nil
        if let button = randomizeButton, button.frame.contains(tapLocation) {
            return // Don't dismiss keyboard if tapping the button
        }
        
        view.endEditing(true) // Dismiss keyboard
    }
}
extension PiggyBankVC {
    func setupHistory() {
        if !allHistories.isEmpty {
            var allMoney = 0
            for (index, history) in allHistories.enumerated() {
                let vw = configureHistoryView(date: formatDate(history.date), value: "+ \(history.amount) $", isLast: false)
                allMoney += Int(history.amount)
                if index % 2 == 0 {
                    vw.backgroundColor = MyColors.borderColor.color
                } else {
                    vw.backgroundColor = .clear
                }
            }
            let lastView = configureHistoryView(date: "Total", value: "\(allMoney) $", isLast: true)
            lastView.backgroundColor = UIColor(red: 74/255, green: 112/255, blue: 45/255, alpha: 1)
            stackToAddHistory.layer.borderWidth = 1.0
            stackToAddHistory.layer.borderColor = MyColors.borderColor.color.cgColor
        }
    }
    
    func configureHistoryView(date: String, value: String, isLast: Bool) -> UIView {
        let historyView = UIView()
        let dateLabel = UILabel()
        dateLabel.text = date
        if isLast {
            dateLabel.font = UIFont(name: "NunitoSans-12ptExtraLight_Bold", size: 14)
        } else {
            dateLabel.font = UIFont(name: "NunitoSans-12ptExtraLight_Regular", size: 14)
        }
        dateLabel.textColor = .white
        dateLabel.textAlignment = .left
        
        let moneyLabel = UILabel()
        moneyLabel.text = value
        moneyLabel.font = UIFont(name: "NunitoSans-12ptExtraLight_Bold", size: 14)
        moneyLabel.textColor = .white
        moneyLabel.textAlignment = .right
        
        historyView.addSubview(dateLabel)
        dateLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(16)
            make.height.equalTo(25)
            make.top.bottom.equalToSuperview().inset(5)
        }
        historyView.addSubview(moneyLabel)
        moneyLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(16)
            make.height.equalTo(25)
            make.top.bottom.equalToSuperview().inset(5)
        }
        stackToAddHistory.addArrangedSubview(historyView)
        return historyView
    }
}
extension PiggyBankVC: UpdateBankStatusDelegate {
    func piggyBankUpdated() {
        for vw in stackToAddHistory.arrangedSubviews {
            vw.removeFromSuperview()
        }
        allHistories = HistoryManager.shared.fetchAllHistories()
        stackToAddHistory.isHidden = allHistories.isEmpty
        historyLabel.isHidden = allHistories.isEmpty
        if !allHistories.isEmpty {
            setupHistory()
        }
    }
}
