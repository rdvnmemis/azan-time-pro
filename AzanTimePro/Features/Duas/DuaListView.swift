import SwiftUI

struct DuaListView: View {
    @State private var duas: [Dua] = []
    @State private var searchText = ""

    private var categories: [String] {
        Array(Set(duas.map(\.category))).sorted()
    }

    private var filteredDuas: [Dua] {
        if searchText.isEmpty { return duas }
        return duas.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.category.localizedCaseInsensitiveContains(searchText) ||
            $0.translation.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                if searchText.isEmpty {
                    ForEach(categories, id: \.self) { category in
                        Section(category) {
                            ForEach(duas.filter { $0.category == category }) { dua in
                                NavigationLink(value: dua) {
                                    DuaRow(dua: dua)
                                }
                            }
                        }
                    }
                } else {
                    ForEach(filteredDuas) { dua in
                        NavigationLink(value: dua) {
                            DuaRow(dua: dua)
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Duas")
            .searchable(text: $searchText, prompt: "Search duas")
            .navigationDestination(for: Dua.self) { dua in
                DuaDetailView(dua: dua)
            }
            .task { loadDuas() }
        }
    }

    private func loadDuas() {
        guard let url = Bundle.main.url(forResource: "duas", withExtension: "json") else { return }
        do {
            let data = try Data(contentsOf: url)
            duas = try JSONDecoder().decode([Dua].self, from: data)
        } catch {
            duas = []
        }
    }
}

private struct DuaRow: View {
    let dua: Dua

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(dua.title)
                .font(.body.bold())
            Text(dua.arabic)
                .font(.subheadline)
                .lineLimit(1)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    DuaListView()
}
