import Foundation
import SwiftData

enum AppStorageKeys {
    static let calculationMethod = "calculationMethod"
    static let madhab = "madhab"
    static let athanEnabled = "athanEnabled"
    static let notificationsEnabled = "notificationsEnabled"
    static let preferOnline = "preferOnline"
    static let hasCompletedOnboarding = "hasCompletedOnboarding"
}

enum PersistenceService {
    static var sharedModelContainer: ModelContainer = {
        let schema = Schema([TasbihSession.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
}
