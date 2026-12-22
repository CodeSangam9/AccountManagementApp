import UIKit
import SwiftData

class AccountListViewController: UIViewController {

    private let context = PersistenceController.shared.container.mainContext

    private var accounts: [Account] = []

    private let tableView = UITableView()
    private let totalBalanceLabel = UILabel()

    private let sampleDataKey = "didInsertSampleAccounts"

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "My Accounts"
        view.backgroundColor = .systemBackground

        setupNavigationBar()
        setupTableView()
        insertSampleAccounts()
        fetchAccounts()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchAccounts()
    }

    private func setupNavigationBar() {

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addAccount)
        )
    }

    private func setupTableView() {

        totalBalanceLabel.font = .boldSystemFont(ofSize: 22)
        totalBalanceLabel.textAlignment = .center
        totalBalanceLabel.textColor = .systemBlue
        totalBalanceLabel.backgroundColor = .secondarySystemBackground

        totalBalanceLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(totalBalanceLabel)

        tableView.register(
            AccountTableViewCell.self,
            forCellReuseIdentifier: AccountTableViewCell.identifier
        )

        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 90

        tableView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            totalBalanceLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            totalBalanceLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            totalBalanceLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            totalBalanceLabel.heightAnchor.constraint(
                equalToConstant: 70
            ),

            tableView.topAnchor.constraint(
                equalTo: totalBalanceLabel.bottomAnchor
            ),
            tableView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            tableView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            tableView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])
    }

    private func insertSampleAccounts() {

        guard !UserDefaults.standard.bool(forKey: sampleDataKey) else {
            return
        }

        do {
            let existingAccounts = try context.fetch(
                FetchDescriptor<Account>()
            )

            if existingAccounts.isEmpty {

                let sampleAccounts = [
                    Account(
                        accountName: "Savings Account",
                        balance: 25000,
                        accountType: "Savings"
                    ),
                    Account(
                        accountName: "Wallet",
                        balance: 6000,
                        accountType: "Current"
                    ),
                    Account(
                        accountName: "Current Account",
                        balance: 50000,
                        accountType: "Current"
                    )
                ]

                for account in sampleAccounts {
                    context.insert(account)
                }

                try context.save()
            }

            UserDefaults.standard.set(true, forKey: sampleDataKey)

        } catch {
            print("Failed to insert sample accounts: \(error)")
        }
    }

    private func fetchAccounts() {

        do {
            let descriptor = FetchDescriptor<Account>()

            accounts = try context.fetch(descriptor)

            calculateTotalBalance()

            tableView.reloadData()

        } catch {
            print("Failed to fetch accounts: \(error)")
        }
    }

    private func calculateTotalBalance() {

        let totalBalance = accounts.reduce(0) { total, account in
            total + account.balance
        }

        totalBalanceLabel.text = String(
            format: "Total Balance: ₹%.2f",
            totalBalance
        )
    }

    @objc private func addAccount() {

        let addAccountVC = AddAccountViewController()

        navigationController?.pushViewController(
            addAccountVC,
            animated: true
        )
    }
}

extension AccountListViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        return accounts.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: AccountTableViewCell.identifier,
            for: indexPath
        ) as! AccountTableViewCell

        let account = accounts[indexPath.row]

        cell.configure(with: account)

        return cell
    }
}

extension AccountListViewController: UITableViewDelegate {
    
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedAccount = accounts[indexPath.row]
        
        let detailsVC = AccountDetailsViewController(
            account: selectedAccount
        )
        
        navigationController?.pushViewController(
            detailsVC,
            animated: true
        )
    }
}
