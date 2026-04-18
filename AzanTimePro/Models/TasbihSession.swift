import Foundation
import SwiftData

@Model
final class TasbihSession {
    var phrase: String
    var count: Int
    var targetCount: Int
    var createdAt: Date

    init(phrase: String = "سبحان الله", count: Int = 0, targetCount: Int = 33, createdAt: Date = .now) {
        self.phrase = phrase
        self.count = count
        self.targetCount = targetCount
        self.createdAt = createdAt
    }
}
