//
//  QuoteCell.swift
//  TestApp
//
//  Created by Behruz Norov on 07/04/26.
//

import UIKit

protocol IsQuoteLikedDelegate: AnyObject {
    func quoteLikeStatusChanged()
    func shareText(text: String)
}

class QuoteCell: UITableViewCell {
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var quoteLabel: UILabel!
    @IBOutlet weak var authorLabel: UILabel!
    @IBOutlet weak var likeButton: UIButton!
    
    var isDateAvailable: Bool?
    var isLiked: Bool?
    var quoteIndex: Int?
    var quote: String?
    var author: String?
    var dateString: String?
    weak var delegate: IsQuoteLikedDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
            
    }
    @IBAction func shareButtonTapped(_ sender: UIButton) {
        guard let author = author, let quote = quote else { return }
        let textToShare = """
Quote
- \(quote)
- By \(author)
"""
        delegate?.shareText(text: textToShare)
    }
    
    @IBAction func likeButtonTapped(_ sender: UIButton) {
        if let isLiked = isLiked, let quoteIndex = quoteIndex {
            var likedArray = UserDataConfiguration.shared.fetchQuotes()
            if isLiked {
                self.isLiked = false
                likeButton.setBackgroundImage( UIImage(named: "emptyLikeIcon"), for: .normal)
                for (index, quoteId) in likedArray.enumerated() {
                    if quoteId == quoteIndex {
                        likedArray.remove(at: index)
                        UserDataConfiguration.shared.setQuote(array: likedArray)
                        break
                    }
                }
            } else {
                self.isLiked = true
                likeButton.setBackgroundImage( UIImage(named: "filledLikeIcon"), for: .normal)
                if !likedArray.contains(quoteIndex) {
                    likedArray.append(quoteIndex)
                    UserDataConfiguration.shared.setQuote(array: likedArray)
                }
            }
        }
        delegate?.quoteLikeStatusChanged()
    }
    
    func setupCell() {
        guard let isDateAvailable = isDateAvailable,
                let isLiked = isLiked,
//                let quoteIndex = quoteIndex,
                let quote = quote,
                let author = author,
                let dateString = dateString else { return }
        if !isDateAvailable {
            dateLabel.isHidden = true
        } else {
            dateLabel.isHidden = false
            dateLabel.text = dateString
        }
        if isLiked {
            likeButton.setBackgroundImage( UIImage(named: "filledLikeIcon"), for: .normal)
        } else {
            likeButton.setBackgroundImage( UIImage(named: "emptyLikeIcon"), for: .normal)
        }
        quoteLabel.text = quote
        authorLabel.text = author
    }
}
