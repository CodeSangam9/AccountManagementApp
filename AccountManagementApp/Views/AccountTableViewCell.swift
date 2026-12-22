import UIKit

class AccountTableViewCell: UITableViewCell {

    static let identifier = "AccountTableViewCell"

    private let accountNameLabel = UILabel()
    private let accountTypeLabel = UILabel()
    private let balanceLabel = UILabel()
    private let accountIconView = UIImageView()

    private let stackView = UIStackView()
    private let contentStackView = UIStackView()

    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    private func setupUI() {

        accountNameLabel.font = .boldSystemFont(ofSize: 17)

        accountTypeLabel.font = .systemFont(ofSize: 14)
        accountTypeLabel.textColor = .secondaryLabel

        balanceLabel.font = .boldSystemFont(ofSize: 16)
        balanceLabel.textColor = .systemBlue

        accountIconView.contentMode = .scaleAspectFit
        accountIconView.tintColor = .systemBlue
        accountIconView.backgroundColor = .secondarySystemBackground
        accountIconView.layer.cornerRadius = 12
        accountIconView.clipsToBounds = true
        accountIconView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: 20,
            weight: .semibold
        )

        NSLayoutConstraint.activate([
            accountIconView.widthAnchor.constraint(equalToConstant: 48),
            accountIconView.heightAnchor.constraint(equalToConstant: 48)
        ])

        stackView.axis = .vertical
        stackView.spacing = 6
        stackView.addArrangedSubview(accountNameLabel)
        stackView.addArrangedSubview(accountTypeLabel)
        stackView.addArrangedSubview(balanceLabel)

        contentStackView.axis = .horizontal
        contentStackView.alignment = .center
        contentStackView.spacing = 14
        contentStackView.addArrangedSubview(accountIconView)
        contentStackView.addArrangedSubview(stackView)
        contentStackView.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(contentStackView)

        NSLayoutConstraint.activate([
            contentStackView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),
            contentStackView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),
            contentStackView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),
            contentStackView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -12
            )
        ])
    }

    func configure(with account: Account) {

        accountNameLabel.text = account.accountName
        accountTypeLabel.text = account.accountType

        let symbolName = account.accountType == "Savings"
            ? "building.columns.fill"
            : "creditcard.fill"
        accountIconView.image = UIImage(systemName: symbolName)

        balanceLabel.text = String(
            format: "₹%.2f",
            account.balance
        )
    }
}
