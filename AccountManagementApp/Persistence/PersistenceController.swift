import Foundation
import SwiftData

//It provides a common database container to all view controllers.
class PersistenceController {

    static let shared = PersistenceController()

    let container: ModelContainer

    private init() {

        do {
            container = try ModelContainer(
                for: Account.self
            )
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }
}
