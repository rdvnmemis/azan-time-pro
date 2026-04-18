import Foundation

struct Ayah: Identifiable, Codable, Equatable {
    var id: String { "\(surahId):\(number)" }
    let surahId: Int
    let number: Int
    let textArabic: String
    let translation: String?
}
