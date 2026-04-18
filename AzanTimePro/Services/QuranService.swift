import Foundation

@Observable
final class QuranService {
    var surahs: [Surah] = []

    func loadSurahs() {
        guard let url = Bundle.main.url(forResource: "quran", withExtension: "json") else {
            return
        }
        do {
            let data = try Data(contentsOf: url)
            surahs = try JSONDecoder().decode([Surah].self, from: data)
        } catch {
            surahs = []
        }
    }
}
