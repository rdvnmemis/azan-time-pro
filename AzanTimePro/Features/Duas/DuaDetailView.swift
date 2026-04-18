import SwiftUI

struct DuaDetailView: View {
    let dua: Dua

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text(dua.category.uppercased())
                        .font(.caption.bold())
                        .foregroundStyle(.green)
                    Text(dua.title)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                }

                VStack(spacing: 12) {
                    Text("Arabic")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(dua.arabic)
                        .font(.system(size: 28))
                        .multilineTextAlignment(.trailing)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .environment(\.layoutDirection, .rightToLeft)
                }
                .padding()
                .background(.ultraThinMaterial, in: .rect(cornerRadius: 12))

                VStack(spacing: 12) {
                    Text("Transliteration")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(dua.transliteration)
                        .font(.body.italic())
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
                .background(.ultraThinMaterial, in: .rect(cornerRadius: 12))

                VStack(spacing: 12) {
                    Text("Translation")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(dua.translation)
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
                .background(.ultraThinMaterial, in: .rect(cornerRadius: 12))

                if !dua.reference.isEmpty {
                    Text(dua.reference)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .padding()
        }
        .navigationTitle(dua.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        DuaDetailView(dua: Dua(
            id: 1,
            category: "Morning",
            title: "Upon Waking Up",
            arabic: "الحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
            transliteration: "Alhamdu lillahil-lathee ahyana ba'da ma amatana wa ilayhin-nushoor",
            translation: "All praise is for Allah who gave us life after having taken it from us and unto Him is the resurrection.",
            reference: "Sahih Al-Bukhari"
        ))
    }
}
