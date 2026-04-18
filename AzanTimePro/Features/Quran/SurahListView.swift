import SwiftUI

struct SurahListView: View {
    @Environment(QuranService.self) private var quranService
    @State private var searchText = ""

    private var filteredSurahs: [Surah] {
        if searchText.isEmpty {
            return quranService.surahs
        }
        return quranService.surahs.filter {
            $0.nameEnglish.localizedCaseInsensitiveContains(searchText) ||
            $0.nameTransliteration.localizedCaseInsensitiveContains(searchText) ||
            $0.nameArabic.contains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List(filteredSurahs) { surah in
                NavigationLink(value: surah) {
                    SurahRow(surah: surah)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Quran")
            .searchable(text: $searchText, prompt: "Search surahs")
            .navigationDestination(for: Surah.self) { surah in
                SurahReaderView(surah: surah)
            }
            .task {
                quranService.loadSurahs()
            }
        }
    }
}

private struct SurahRow: View {
    let surah: Surah

    var body: some View {
        HStack(spacing: 16) {
            Text("\(surah.id)")
                .font(.caption.bold())
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(.green.gradient, in: .circle)

            VStack(alignment: .leading, spacing: 2) {
                Text(surah.nameTransliteration)
                    .font(.body.bold())
                Text(surah.nameEnglish)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(surah.nameArabic)
                    .font(.title3)
                Text("\(surah.ayahCount) ayahs")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    SurahListView()
        .environment(QuranService())
}
