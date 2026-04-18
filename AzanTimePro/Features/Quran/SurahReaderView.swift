import SwiftUI

struct SurahReaderView: View {
    let surah: Surah
    @State private var fontSize: CGFloat = 28

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text(surah.nameArabic)
                        .font(.system(size: 40, weight: .bold))
                    Text(surah.nameTransliteration)
                        .font(.title2)
                    Text(surah.nameEnglish)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("\(surah.ayahCount) Ayahs • \(surah.revelationType.rawValue)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.ultraThinMaterial, in: .rect(cornerRadius: 16))

                if surah.id != 9 {
                    Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ")
                        .font(.system(size: fontSize))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                VStack(spacing: 16) {
                    Text("Full Quran text will be available in a future update.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                    Image(systemName: "book.pages")
                        .font(.system(size: 60))
                        .foregroundStyle(.tertiary)
                }
                .padding(.vertical, 40)
            }
            .padding()
        }
        .navigationTitle(surah.nameTransliteration)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button("Increase Font") { fontSize = min(fontSize + 2, 48) }
                    Button("Decrease Font") { fontSize = max(fontSize - 2, 18) }
                } label: {
                    Image(systemName: "textformat.size")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SurahReaderView(surah: Surah(
            id: 1,
            nameArabic: "الفاتحة",
            nameEnglish: "The Opening",
            nameTransliteration: "Al-Fatihah",
            ayahCount: 7,
            revelationType: .meccan
        ))
    }
}
