import UIKit
import SwiftData

final class AddAccountViewController: UIViewController {
    private let context = PersistenceController.shared.container.mainContext
    private let formView = AccountFormView()
    private let account: Account?

    init(account: Account? = nil) {
        self.account = account
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = account == nil ? "Add Account" : "Edit Account"
        view.backgroundColor = .systemBackground

        if let account {
            formView.configure(name: account.accountName, balance: account.balance, type: account.accountType)
        }

        setupUI()
    }

    private func setupUI() {
        let buttonTitle = account == nil ? "Save Account" : "Update Account"
        let action = account == nil ? #selector(saveAccount) : #selector(updateAccount)
        let actionButton = makeActionButton(title: buttonTitle, action: action)

        let stack = UIStackView(arrangedSubviews: [formView, actionButton])
        stack.axis = .vertical
        stack.spacing = 30
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    @objc private func saveAccount() {
        guard let name = formView.accountName, !name.isEmpty,
              let balance = formView.balance, balance > 0 else {
            showAlert(title: "Invalid Details", message: "Please enter a valid account name and balance.")
            return
        }

        context.insert(Account(accountName: name, balance: balance, accountType: formView.accountType))
        persistChanges(errorTitle: "Save Failed")
    }

    @objc private func updateAccount() {
        guard let account,
              let name = formView.accountName, !name.isEmpty,
              let balance = formView.balance, balance > 0 else {
            showAlert(title: "Invalid Details", message: "Please enter a valid account name and balance.")
            return
        }

        account.accountName = name
        account.balance = balance
        account.accountType = formView.accountType
        persistChanges(errorTitle: "Update Failed")
    }

    private func persistChanges(errorTitle: String) {
        do {
            try context.save()
            navigationController?.popViewController(animated: true)
        } catch {
            showAlert(title: errorTitle, message: error.localizedDescription)
        }
    }

    private func makeActionButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 17)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
