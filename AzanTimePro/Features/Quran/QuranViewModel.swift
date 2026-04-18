import Foundation

@Observable
final class QuranViewModel {
    var surahs: [Surah] = []
    var selectedSurah: Surah?
    var isLoading = false

    private let quranService: QuranService

    init(quranService: QuranService = QuranService()) {
        self.quranService = quranService
    }

    func loadSurahs() {
        isLoading = true
        quranService.loadSurahs()
        surahs = quranService.surahs
        isLoading = false
    }
}
