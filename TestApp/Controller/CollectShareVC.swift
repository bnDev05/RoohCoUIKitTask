//
//  CollectShareVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

class CollectShareVC: UIViewController {
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var balanceLabel: UILabel!
    @IBOutlet weak var searchView: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    let data = Shares.fetchAllShares()
//    var userHaveShares = CoreDataManager.shared.fetchAllShares()
    let initialCoreDataValue = CoreDataManager.shared.fetchAllShares()
    let initialMoney = UserDataConfiguration.shared.fetchBalance()
    var userInformation = CoreDataManager.shared.fetchAllShares()
    var filteredData: [Shares] = [] // Filtered data
    var isFiltering: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
        searchTextField.delegate = self // ✅ Set delegate for text field
        let nib = UINib(nibName: "ShareCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "shareCell")
        setupTableHeaderView()
        setupTapGesture()
        searchView.layer.borderWidth = 1
        searchView.layer.borderColor = MyColors.borderColor.color.cgColor
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
        balanceLabel.text = "\(UserDataConfiguration.shared.fetchBalance()) $"

        if let tabBarVC = tabBarController as? TabBarController {
            tabBarVC.setCustomTabBarHidden(true)
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)

        if let tabBarVC = tabBarController as? TabBarController {
            tabBarVC.setCustomTabBarHidden(false)
        }
    }

    @IBAction func backTapped(_ sender: UIButton) {
        backToPreviousData()
        navigationController?.popToRootViewController(animated: true)
    }
    
    @IBAction func saveTapped(_ sender: UIButton) {
        navigationController?.popToRootViewController(animated: true)
    }

    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func backToPreviousData() {
        CoreDataManager.shared.deleteAllShares()
        for share in initialCoreDataValue {
            CoreDataManager.shared.createShare(name: share.name, price: Int(share.price), amount: Int(share.amount), percentage: share.percentage, image: Int(share.image))
        }
        UserDataConfiguration.shared.setBalance(newValue: initialMoney)
    }
    
    func filterShares(for searchText: String) {
        if searchText.isEmpty {
            isFiltering = false
        } else {
            isFiltering = true
            filteredData = data.filter { $0.name.lowercased().contains(searchText.lowercased()) }
        }
        tableView.reloadData()
    }
}
extension CollectShareVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isFiltering ? filteredData.count : data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "shareCell", for: indexPath) as! ShareCell
        let cellData = isFiltering ? filteredData[indexPath.row] : data[indexPath.row]
        cell.isPlusMinusStackHidden = false
        cell.amount = 0
        cell.availableShare = nil
        if let matchingShare = userInformation.first(where: { $0.image == cellData.icon }) {
            cell.amount = Int(matchingShare.amount)
            cell.availableShare = matchingShare
        } else {
            cell.amount = 0
            cell.availableShare = nil
        }
        cell.index = indexPath.row
        cell.delegate = self
        cell.percentage = cellData.percentage
        cell.price = Int(cellData.price)
        cell.setupUI(icon: Int(cellData.icon), name: cellData.name, price: Int(cellData.price), percentage: cellData.percentage)
        return cell
    }
    private func setupTableHeaderView() {
        searchView.frame = CGRect(x: 0, y: 0, width: tableView.frame.width, height: 51)
        tableView.tableHeaderView = searchView
    }
}
extension CollectShareVC: ShareStatusDelegate {
    func valueChanged(index: Int, money: Int, amount: Int, share: Share?) {
        let newShare = isFiltering ? filteredData[index] : data[index]
        if amount == 1 {
            if let share = share {
                CoreDataManager.shared.updateShare(share, name: share.name, price: Int(share.price), amount: 1, percentage: share.percentage, image: Int(share.image))
            } else {
                CoreDataManager.shared.createShare(name: newShare.name, price: newShare.price, amount: 1, percentage: newShare.percentage, image: Int(newShare.icon))
            }
        } else if amount == 0 {
            if let share = share {
                CoreDataManager.shared.deleteShare(share)
            }
        } else {
            if let share = share {
                CoreDataManager.shared.updateShare(share, name: share.name, price: Int(share.price), amount: amount, percentage: share.percentage, image: Int(share.image))
            }
        }
        
        // ✅ Refresh data to reflect changes
        userInformation = CoreDataManager.shared.fetchAllShares()
        balanceLabel.text = "\(money) $"
//        tableView.reloadSections([0], with: .none)
        tableView.reloadData()
        tableView.layoutIfNeeded()
        tableView.tableHeaderView = searchView  // Reassign the header view
    }
}
extension CollectShareVC: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let updatedText = (currentText as NSString).replacingCharacters(in: range, with: string)
        filterShares(for: updatedText)
        return true
    }
}
