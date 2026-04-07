//
//  ShareCell.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

protocol ShareStatusDelegate: AnyObject {
    func valueChanged(index: Int, money: Int, amount: Int, share: Share?)
}

class ShareCell: UITableViewCell {
    @IBOutlet weak var shareIconImageView: UIImageView!
    @IBOutlet weak var shareNameLabel: UILabel!
    @IBOutlet weak var sharePriceLabel: UILabel!
    @IBOutlet weak var percentageLabel: UILabel!
    @IBOutlet weak var shareAmountLabel: UILabel!
    @IBOutlet weak var plusMinusStack: UIStackView!
    
    var isPlusMinusStackHidden: Bool?
    var amount: Int?
    var percentage: Double?
    var price: Int?
    weak var delegate: ShareStatusDelegate?
    var index: Int?
    var availableShare: Share?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        
    }
    
    @IBAction func minusTapped(_ sender: UIButton) {
        var money = UserDataConfiguration.shared.fetchBalance()
        if let amount = amount, let price = price, let index = index {
            if amount > 0 {
                self.amount = amount - 1
                money += (price)
                UserDataConfiguration.shared.setBalance(newValue: money)
                delegate?.valueChanged(index: index, money: money, amount: self.amount ?? 0, share: availableShare)
                shareAmountLabel.text = "\(self.amount ?? 0)"
            }
        }
    }
    
    @IBAction func plusGotTapped(_ sender: UIButton) {
        var money = UserDataConfiguration.shared.fetchBalance()
        if let amount = amount, let price = price, let index = index {
            if money >= price {
                money -= (price)
                UserDataConfiguration.shared.setBalance(newValue: money)
                self.amount = amount + 1
                delegate?.valueChanged(index: index, money: money, amount: self.amount ?? 0, share: availableShare)
                shareAmountLabel.text = "\(self.amount ?? 0)"
            }
        }
    }
    
    func setupUI(icon: Int, name: String, price: Int, percentage: Double) {
        guard let isPlusMinusStackHidden = isPlusMinusStackHidden else { return }
        plusMinusStack.isHidden = isPlusMinusStackHidden
        if let amount = amount {
            shareAmountLabel.text = "\(amount)"
        }
        shareIconImageView.image = UIImage(named: "share\(icon)")
        shareNameLabel.text = name
        sharePriceLabel.text = "\(price) $"
        percentageLabel.text = "+ \(percentage) %"
    }
}
