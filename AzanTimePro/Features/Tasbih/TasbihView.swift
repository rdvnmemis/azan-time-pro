import SwiftUI
import SwiftData

struct TasbihView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TasbihSession.createdAt, order: .reverse) private var sessions: [TasbihSession]
    @State private var viewModel = TasbihViewModel()
    @State private var showHistory = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()

                phraseSelector

                counterDisplay

                tapArea

                targetIndicator

                Spacer()

                resetButton
            }
            .padding()
            .navigationTitle("Tasbih")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showHistory.toggle()
                    } label: {
                        Image(systemName: "clock.arrow.circlepath")
                    }
                }
            }
            .sheet(isPresented: $showHistory) {
                TasbihHistorySheet(sessions: sessions)
            }
        }
    }

    private var phraseSelector: some View {
        Menu {
            ForEach(TasbihViewModel.defaultPhrases, id: \.self) { phrase in
                Button(phrase) {
                    viewModel.currentPhrase = phrase
                    viewModel.reset()
                }
            }
        } label: {
            Text(viewModel.currentPhrase)
                .font(.system(size: 24))
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(.ultraThinMaterial, in: .capsule)
        }
    }

    private var counterDisplay: some View {
        Text("\(viewModel.count)")
            .font(.system(size: 96, weight: .bold, design: .rounded))
            .foregroundStyle(.green)
            .contentTransition(.numericText())
            .animation(.snappy, value: viewModel.count)
    }

    private var tapArea: some View {
        Button {
            viewModel.increment()
            if viewModel.count <= viewModel.targetCount {
                let generator = UIImpactFeedbackGenerator(style: .medium)
                generator.impactOccurred()
            }
            if viewModel.count == viewModel.targetCount {
                let generator = UINotificationFeedbackGenerator()
                generator.notificationOccurred(.success)
            }
        } label: {
            Circle()
                .fill(.green.gradient)
                .frame(width: 160, height: 160)
                .overlay {
                    Image(systemName: "hand.tap")
                        .font(.system(size: 48))
                        .foregroundStyle(.white)
                }
                .shadow(color: .green.opacity(0.3), radius: 16, y: 8)
        }
        .buttonStyle(.plain)
    }

    private var targetIndicator: some View {
        VStack(spacing: 8) {
            ProgressView(value: min(Double(viewModel.count), Double(viewModel.targetCount)),
                        total: Double(viewModel.targetCount))
                .tint(.green)
                .scaleEffect(y: 2)

            HStack {
                Text("Target: \(viewModel.targetCount)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Menu {
                    ForEach([33, 99, 100, 500, 1000], id: \.self) { target in
                        Button("\(target)") {
                            viewModel.targetCount = target
                        }
                    }
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.caption)
                }
            }
        }
        .padding(.horizontal, 32)
    }

    private var resetButton: some View {
        Button(role: .destructive) {
            if viewModel.count > 0 {
                let session = TasbihSession(
                    phrase: viewModel.currentPhrase,
                    count: viewModel.count,
                    targetCount: viewModel.targetCount
                )
                modelContext.insert(session)
            }
            viewModel.reset()

            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.warning)
        } label: {
            Label("Reset & Save", systemImage: "arrow.counterclockwise")
                .font(.body.bold())
                .foregroundStyle(.red)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(.red.opacity(0.1), in: .capsule)
        }
    }
}

private struct TasbihHistorySheet: View {
    let sessions: [TasbihSession]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(sessions) { session in
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(session.phrase)
                            .font(.body.bold())
                        Text(session.createdAt, style: .date)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("\(session.count)/\(session.targetCount)")
                        .font(.system(.body, design: .monospaced))
                        .foregroundStyle(.green)
                }
            }
            .navigationTitle("History")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .overlay {
                if sessions.isEmpty {
                    ContentUnavailableView("No Sessions Yet", systemImage: "circle.circle",
                        description: Text("Your tasbih sessions will appear here."))
                }
            }
        }
    }
}

#Preview {
    TasbihView()
        .modelContainer(PersistenceService.sharedModelContainer)
}
