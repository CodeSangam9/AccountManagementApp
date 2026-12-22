import UIKit

final class AccountFormView: UIView {
    private let nameField = UITextField()
    private let balanceField = UITextField()
    private let accountTypeControl = UISegmentedControl(items: ["Savings", "Current"])

    var accountName: String? {
        nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var balance: Double? {
        guard let text = balanceField.text else { return nil }
        return Double(text)
    }

    var accountType: String {
        accountTypeControl.selectedSegmentIndex == 0 ? "Savings" : "Current"
    }

    init() {
        super.init(frame: .zero)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(name: String, balance: Double, type: String) {
        nameField.text = name
        balanceField.text = String(balance)
        accountTypeControl.selectedSegmentIndex = type == "Savings" ? 0 : 1
    }

    private func setupUI() {
        nameField.placeholder = "Enter account name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.returnKeyType = .next

        balanceField.placeholder = "Enter balance"
        balanceField.borderStyle = .roundedRect
        balanceField.keyboardType = .decimalPad

        let stack = UIStackView(arrangedSubviews: [
            makeLabel("Account Name"), nameField,
            makeLabel("Balance"), balanceField,
            makeLabel("Account Type"), accountTypeControl
        ])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    private func makeLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .boldSystemFont(ofSize: 16)
        return label
    }
}
