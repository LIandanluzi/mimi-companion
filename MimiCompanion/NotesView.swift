import SwiftUI

struct NotesView: View {
    @EnvironmentObject private var store: AppStore
    @State private var draft: String = ""
    @FocusState private var inputFocused: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                inputBar

                if store.notes.isEmpty {
                    emptyState
                } else {
                    List {
                        ForEach(store.notes) { note in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(note.text)
                                    .font(.body)
                                Text(note.createdAt.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                            .listRowBackground(Color.mimiCard)
                        }
                        .onDelete(perform: store.deleteNotes)
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                }
            }
            .background(Color.mimiCream.ignoresSafeArea())
            .navigationTitle("小纸条")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var inputBar: some View {
        HStack(spacing: 10) {
            TextField("写一句话给幂幂…", text: $draft, axis: .vertical)
                .lineLimit(1...3)
                .focused($inputFocused)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                .submitLabel(.done)
                .onSubmit(save)

            Button(action: save) {
                Image(systemName: "paperplane.fill")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                            ? Color.mimiRose.opacity(0.4)
                            : Color.mimiWine,
                        in: Circle()
                    )
            }
            .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(16)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Text("🌸")
                .font(.system(size: 48))
            Text("还没有纸条")
                .font(.headline)
                .foregroundStyle(Color.mimiWine)
            Text("主人想对幂幂说的话，写在这里，我都收着。")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(32)
    }

    private func save() {
        store.addNote(draft)
        draft = ""
        inputFocused = false
    }
}

#Preview {
    NotesView()
        .environmentObject(AppStore())
}
