import UIKit
import SwiftData

final class AddAccountViewController: UIViewController {
    private let context = PersistenceController.shared.container.mainContext
    private let formView = AccountFormView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Add Account"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        let saveButton = makeActionButton(title: "Save Account", action: #selector(saveAccount))
        let stack = UIStackView(arrangedSubviews: [formView, saveButton])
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
    
    @objc private func addAccount() {

        let addAccountVC = AddAccountViewController()

        navigationController?.pushViewController(
            addAccountVC,
            animated: true
        )
    }

    @objc private func saveAccount() {
        guard let name = formView.accountName, !name.isEmpty,
              let balance = formView.balance, balance > 0 else {
            showAlert(title: "Invalid Details", message: "Please enter a valid account name and balance.")
            return
        }

        context.insert(Account(accountName: name, balance: balance, accountType: formView.accountType))

        do {
            try context.save()
            navigationController?.popViewController(animated: true)
        } catch {
            showAlert(title: "Save Failed", message: error.localizedDescription)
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
