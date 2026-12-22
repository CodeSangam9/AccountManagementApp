import UIKit
import SwiftData

class AccountListViewController: UIViewController {

    private let context = PersistenceController.shared.container.mainContext

    private var accounts: [Account] = []

    private let tableView = UITableView()
    private let totalBalanceLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "My Accounts"
        view.backgroundColor = .systemBackground

        setupNavigationBar()
        setupTableView()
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
        totalBalanceLabel.textColor = .systemRed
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
        tableView.estimatedRowHeight = 100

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
