import UIKit
import SwiftData

class AccountDetailsViewController: UIViewController {

    private let context = PersistenceController.shared.container.mainContext

    let account: Account

    private let accountNameLabel = UILabel()
    private let accountTypeLabel = UILabel()
    private let balanceLabel = UILabel()

    private let detailsStackView = UIStackView()

    init(account: Account) {
        self.account = account
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Account Details"
        view.backgroundColor = .systemBackground

        setupNavigationBar()
        setupUI()
        displayAccountDetails()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        displayAccountDetails()
    }

    private func setupNavigationBar() {

        let editButton = UIBarButtonItem(
            title: "Edit",
            style: .plain,
            target: self,
            action: #selector(editAccount)
        )
        let deleteButton = UIBarButtonItem(
            title: "Delete",
            style: .plain,
            target: self,
            action: #selector(deleteAccount)
        )
        navigationItem.rightBarButtonItems = [editButton, deleteButton]
    }

    private func setupUI() {

        accountNameLabel.font = .boldSystemFont(ofSize: 24)
        accountNameLabel.textAlignment = .center

        accountTypeLabel.font = .systemFont(ofSize: 17)
        accountTypeLabel.textAlignment = .center
        accountTypeLabel.textColor = .secondaryLabel

        balanceLabel.font = .boldSystemFont(ofSize: 28)
        balanceLabel.textAlignment = .center
        balanceLabel.textColor = .systemBlue

        detailsStackView.axis = .vertical
        detailsStackView.spacing = 20
        detailsStackView.alignment = .fill

        detailsStackView.addArrangedSubview(accountNameLabel)
        detailsStackView.addArrangedSubview(accountTypeLabel)
        detailsStackView.addArrangedSubview(balanceLabel)

        detailsStackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(detailsStackView)

        NSLayoutConstraint.activate([
            detailsStackView.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),
            detailsStackView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            detailsStackView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            )
        ])
    }

    private func displayAccountDetails() {

        accountNameLabel.text = account.accountName
        accountTypeLabel.text = "Account Type: \(account.accountType)"

        balanceLabel.text = String(
            format: "₹%.2f",
            account.balance
        )
    }

    @objc private func editAccount() {
        let editController = AddAccountViewController(account: account)
        navigationController?.pushViewController(editController, animated: true)
    }

    @objc private func deleteAccount() {

        let alert = UIAlertController(
            title: "Delete Account",
            message: "Are you sure you want to delete this account? This action cannot be undone.",
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in

                guard let self = self else {
                    return
                }

                self.context.delete(self.account)

                do {
                    try self.context.save()
                    self.navigationController?.popViewController(animated: true)

                } catch {
                    self.showAlert(
                        title: "Delete Failed",
                        message: error.localizedDescription
                    )
                }
            }
        )

        present(alert, animated: true)
    }

    private func showAlert(title: String, message: String) {

        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }
}


