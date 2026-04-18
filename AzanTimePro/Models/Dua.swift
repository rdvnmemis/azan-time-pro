import Foundation

struct Dua: Identifiable, Codable, Equatable {
    let id: Int
    let category: String
    let title: String
    let arabic: String
    let transliteration: String
    let translation: String
    let reference: String
}
