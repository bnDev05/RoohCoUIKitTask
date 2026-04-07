//
//  ProfitabilityVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit
import SnapKit

class ProfitabilityVC: UIViewController {
    @IBOutlet var periodSelectionButtons: [UIButton]!
    @IBOutlet weak var progressStack: UIStackView!
    @IBOutlet weak var spentAmountLabel: UILabel!
    @IBOutlet weak var afterPeriodLabel: UILabel!
    @IBOutlet weak var afterPeriodAmountLabel: UILabel!
    @IBOutlet weak var myProfitLabel: UILabel!
    
    var userData = CoreDataManager.shared.fetchAllShares()
    var progressViews: [UIProgressView] = []
    var percentageLabels: [UILabel] = []
    var initialSelection = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
        userData = CoreDataManager.shared.fetchAllShares()
        initialSelection = 0
        setupStack()
        setupDurationButtonsStatus(to: initialSelection)
        setupProfitAmount()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        for vw in progressStack.arrangedSubviews {
            vw.removeFromSuperview()
        }
        percentageLabels = []
        progressViews = []
    }
    
    @IBAction func editSharesGotTapped(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "CollectShareVC") as! CollectShareVC
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func periodSelected(_ sender: UIButton) {
        setupDurationButtonsStatus(to: sender.tag)
        initialSelection = sender.tag
        updateProfitValues()
        setupProfitAmount()
    }
}
extension ProfitabilityVC {
    func setupStack() {
        for (i, data) in userData.enumerated() {
            let backStack = UIStackView()
            backStack.axis = .vertical
            backStack.tag = i
            backStack.spacing = 4
            let infoStack = UIStackView()
            infoStack.axis = .horizontal
            infoStack.tag = i
            let progressView = UIProgressView()
            progressView.tag = i
            progressView.layer.masksToBounds = true
            progressView.layer.cornerRadius = 4
            progressView.progressTintColor = MyColors.progressColor.color
            progressView.trackTintColor = .init(white: 1, alpha: 0.08)
            progressViews.append(progressView)
            let nameLabel = UILabel()
            nameLabel.font = FontManager.regular.font(size: 14)
            nameLabel.textColor = .white
            nameLabel.textAlignment = .left
            nameLabel.tag = i
            let percentageLabel = UILabel()
            percentageLabel.tag = i
            percentageLabel.font = FontManager.bold.font(size: 14)
            percentageLabel.textColor = .white
            percentageLabel.textAlignment = .right
            percentageLabels.append(percentageLabel)
            progressStack.addArrangedSubview(backStack)
            backStack.addArrangedSubview(infoStack)
            backStack.addArrangedSubview(progressView)
            progressView.snp.makeConstraints { make in
                make.height.equalTo(8)
            }
            infoStack.addArrangedSubview(nameLabel)
            infoStack.addArrangedSubview(percentageLabel)
            percentageLabel.snp.makeConstraints { make in
                make.width.equalTo(150)
            }
            
            nameLabel.text = data.name
            var calculatedPercentage = (data.percentage / 100)
            if initialSelection == 0 {
                calculatedPercentage /= 12
            } else {
                calculatedPercentage = (pow((1.0 + calculatedPercentage), Double(initialSelection)) - 1)
            }
            percentageLabel.text = "\(Int(calculatedPercentage * 100))%"
            progressView.progress = Float(calculatedPercentage)
        }
    }
    
    func updateProfitValues() {
        for (i, data) in userData.enumerated() {
            var calculatedPercentage = (data.percentage / 100)
            if initialSelection == 0 {
                calculatedPercentage /= 12
            } else {
                calculatedPercentage = (pow((1.0 + calculatedPercentage), Double(initialSelection)) - 1)
            }
            percentageLabels[i].text = "\(Int(calculatedPercentage * 100))%"
            progressViews[i].setProgress(Float(calculatedPercentage), animated: true)
        }
    }
    
    func setupDurationButtonsStatus(to index: Int) {
        for btn in periodSelectionButtons {
            if btn.tag == index {
                btn.layer.borderWidth = 2.0
                btn.layer.borderColor = UIColor.white.cgColor
            } else {
                btn.layer.borderWidth = 1.0
                btn.layer.borderColor = MyColors.borderColor.color.cgColor
            }
        }
    }
    
    func setupProfitAmount() {
        var spentValue = 0
        var profitValue = 0
        for (i, data) in userData.enumerated() {
            spentValue += Int(data.amount * data.price)
            var calculatedPercentage = (data.percentage / 100)
            if initialSelection == 0 {
                afterPeriodLabel.text = "Amount after 1 month"
                calculatedPercentage /= 12
            } else {
                if initialSelection == 1 {
                    afterPeriodLabel.text = "Amount after 1 year"
                } else {
                    afterPeriodLabel.text = "Amount after \(initialSelection) months"
                }
                calculatedPercentage = (pow((1.0 + calculatedPercentage), Double(initialSelection)) - 1)
            }
            profitValue = Int(Double(spentValue) * calculatedPercentage)
        }
        spentAmountLabel.text = "\(spentValue) $"
        afterPeriodAmountLabel.text = "\(spentValue + profitValue) $"
        myProfitLabel.text = "\(profitValue) $"
    }
}
