//
//  HomeVC.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

class HomeVC: UIViewController {
    @IBOutlet weak var searchView: UIView!
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var balanceLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var addSharesStackView: UIStackView!
    @IBOutlet weak var editSharesButton: UIButton!
    
    var data = CoreDataManager.shared.fetchAllShares()
    var filteredData: [Share] = [] // Filtered data
    var isFiltering: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        searchView.layer.borderWidth = 1
        searchView.layer.borderColor = MyColors.borderColor.color.cgColor
        tableView.delegate = self
        tableView.dataSource = self
        searchTextField.delegate = self
        let nib = UINib(nibName: "ShareCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "shareCell")
        setupTableHeaderView()
        setupTapGesture()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
        balanceLabel.text = "\(UserDataConfiguration.shared.fetchBalance()) $"
        data = CoreDataManager.shared.fetchAllShares()
        if data.isEmpty {
            tableView.isHidden = true
            editSharesButton.isHidden = true
            addSharesStackView.isHidden = false
        } else {
            tableView.isHidden = false
            editSharesButton.isHidden = false
            addSharesStackView.isHidden = true
            tableView.reloadData()
        }
    }
    
    @IBAction func addSharesGotTapped(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "CollectShareVC") as! CollectShareVC
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func funceditBalanceGotTapped(_ sender: UIButton) {
        if let vc = storyboard?.instantiateViewController(withIdentifier: "SettingAccountVC") as? SettingAccountVC {
            vc.isUpdate = UserDataConfiguration.shared.fetchBalance()
            navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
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
extension HomeVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isFiltering ? filteredData.count : data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "shareCell", for: indexPath) as! ShareCell
        let cellData = isFiltering ? filteredData[indexPath.row] : data[indexPath.row]
        cell.isPlusMinusStackHidden = true
        cell.amount = Int(cellData.amount)
        cell.percentage = cellData.percentage
        cell.price = Int(cellData.price)
        cell.setupUI(icon: Int(cellData.image), name: cellData.name, price: Int(cellData.price), percentage: cellData.percentage)
        return cell
    }
    
    private func setupTableHeaderView() {
        searchView.frame = CGRect(x: 0, y: 0, width: tableView.frame.width, height: 51)
        tableView.tableHeaderView = searchView
    }
}

extension HomeVC: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let updatedText = (currentText as NSString).replacingCharacters(in: range, with: string)
        filterShares(for: updatedText)
        return true
    }
}
