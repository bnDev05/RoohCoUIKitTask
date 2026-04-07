//
//  QuotesVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

class QuotesVC: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    var userLikedQuotes = UserDataConfiguration.shared.fetchQuotes()
    let allQuotes = Quotes.fetchQuotes()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
    }
}
extension QuotesVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return allQuotes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "quoteCell", for: indexPath) as! QuoteCell
        let arrayOfQuotes = rearrangeArray()
        let quoteData = arrayOfQuotes[indexPath.row]
        cell.delegate = self
        cell.quoteIndex = quoteData.index
        cell.quote = quoteData.quote
        cell.author = quoteData.author
        if userLikedQuotes.contains(quoteData.index) {
            if indexPath.row == 0 {
                cell.isDateAvailable = true
                cell.dateString = "Saved"
            } else {
                cell.isDateAvailable = false
                cell.dateString = "Saved"
            }
            cell.isLiked = true
        } else {
            cell.isLiked = false
            cell.isDateAvailable = true
            cell.dateString = formatDate(quoteData.date)
        }
        cell.setupCell()
        return cell
    }
    
    func formatDate(_ date: Date) -> String {
        let calendar = Calendar.current
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        
        if calendar.isDateInToday(date) {
            return "Today"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            return formatter.string(from: date)
        }
    }
    
    func rearrangeArray() -> [Quotes] {
        let likedQuotes = UserDataConfiguration.shared.fetchQuotes()
        let availableQuotes = Quotes.fetchQuotes()
        var quotesToReturn: [Quotes] = []
        var sortedQuotes: [Quotes] = []
        for availableQuote in availableQuotes {
            if likedQuotes.contains(availableQuote.index) {
                quotesToReturn.append(availableQuote)
            } else {
                sortedQuotes.append(availableQuote)
            }
        }
        sortedQuotes = sortedQuotes.sorted { $0.date > $1.date }
        for sortedQuote in sortedQuotes {
            quotesToReturn.append(sortedQuote)
        }
        return quotesToReturn
    }
}
extension QuotesVC: IsQuoteLikedDelegate {
    func shareText(text: String) {
        let activityVC = UIActivityViewController(activityItems: [text], applicationActivities: nil)
        present(activityVC, animated: true, completion: nil)
    }
    
    func quoteLikeStatusChanged() {
        userLikedQuotes = UserDataConfiguration.shared.fetchQuotes()
        tableView.reloadData()
    }
}
