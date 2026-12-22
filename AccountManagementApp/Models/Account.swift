import Foundation
import SwiftData

@Model
class Account {

    @Attribute(.unique)
    var id: UUID

    var accountName: String
    var balance: Double
    var accountType: String

    init(
        accountName: String,
        balance: Double,
        accountType: String
    ) {
        self.id = UUID()
        self.accountName = accountName
        self.balance = balance
        self.accountType = accountType
    }
}

