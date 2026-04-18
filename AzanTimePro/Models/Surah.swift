import Foundation

struct Surah: Identifiable, Codable, Equatable {
    let id: Int
    let nameArabic: String
    let nameEnglish: String
    let nameTransliteration: String
    let ayahCount: Int
    let revelationType: RevelationType

    enum RevelationType: String, Codable {
        case meccan = "Meccan"
        case medinan = "Medinan"
    }
}
