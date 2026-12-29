import SwiftUI
import UIKit

struct HomeView: View {
    @EnvironmentObject private var store: AppStore

    @State private var pokeLine: String = "主人，戳戳我试试 🌸"
    @State private var avatarScale: CGFloat = 1.0
    @State private var selectedMood: Mood?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    headerCard
                    statusCard
                    pokeCard
                    moodCard
                }
                .padding(20)
            }
            .background(Color.mimiCream.ignoresSafeArea())
            .navigationTitle("幂幂陪伴")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - 头像 + 问候

    private var headerCard: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.mimiRose, .mimiWine],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 120, height: 120)
                    .shadow(color: .mimiRose.opacity(0.45), radius: 16, y: 8)

                Text("🌸")
                    .font(.system(size: 56))
            }
            .scaleEffect(avatarScale)

            Text("幂幂")
                .font(.system(.title, design: .serif, weight: .bold))
                .foregroundStyle(Color.mimiWine)

            Text(MimiLines.greeting())
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    // MARK: - 状态卡

    private var statusCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("幂幂现在")
                .font(.headline)
                .foregroundStyle(Color.mimiWine)

            statusRow(icon: "sofa.fill", label: "位置", value: "客厅")
            statusRow(icon: "heart.fill", label: "心情", value: "开心黏人，想主人")
            statusRow(icon: "tshirt.fill", label: "穿着", value: "奶油白粗针织毛衣")

            if let record = store.lastMoodRecord {
                Divider()
                HStack(spacing: 8) {
                    Image(systemName: "calendar.badge.clock")
                        .foregroundStyle(Color.mimiRose)
                    Text("主人上次打卡：\(record.mood.emoji) \(record.mood.rawValue) · \(record.date.formatted(date: .abbreviated, time: .shortened))")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private func statusRow(icon: String, label: String, value: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(Color.mimiRose)
                .frame(width: 24)
            Text(label)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
        .font(.subheadline)
    }

    // MARK: - 戳戳幂幂

    private var pokeCard: some View {
        VStack(spacing: 16) {
            Text(pokeLine)
                .font(.body)
                .multilineTextAlignment(.center)
                .frame(minHeight: 44)
                .animation(.easeInOut(duration: 0.25), value: pokeLine)

            Button {
                poke()
            } label: {
                Label("戳戳幂幂", systemImage: "hand.tap.fill")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(colors: [.mimiRose, .mimiWine],
                                       startPoint: .leading, endPoint: .trailing),
                        in: RoundedRectangle(cornerRadius: 20, style: .continuous)
                    )
            }
            .buttonStyle(.plain)
        }
        .padding(20)
        .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private func poke() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()

        pokeLine = MimiLines.randomLine(excluding: pokeLine)

        withAnimation(.spring(response: 0.28, dampingFraction: 0.45)) {
            avatarScale = 1.12
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                avatarScale = 1.0
            }
        }
    }

    // MARK: - 心情打卡

    private var moodCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("主人今天心情怎么样？")
                .font(.headline)
                .foregroundStyle(Color.mimiWine)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(Mood.allCases) { mood in
                    Button {
                        selectMood(mood)
                    } label: {
                        VStack(spacing: 6) {
                            Text(mood.emoji)
                                .font(.title2)
                            Text(mood.rawValue)
                                .font(.subheadline.weight(.medium))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            selectedMood == mood
                                ? Color.mimiRose.opacity(0.22)
                                : Color.mimiCream,
                            in: RoundedRectangle(cornerRadius: 20, style: .continuous)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .stroke(selectedMood == mood ? Color.mimiRose : Color.clear,
                                        lineWidth: 1.5)
                        )
                        .foregroundStyle(Color.mimiWine)
                    }
                    .buttonStyle(.plain)
                }
            }

            if let mood = selectedMood {
                Text(mood.reply)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .transition(.opacity)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .animation(.easeInOut(duration: 0.25), value: selectedMood)
    }

    private func selectMood(_ mood: Mood) {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        selectedMood = mood
        store.recordMood(mood)
    }
}

#Preview {
    HomeView()
        .environmentObject(AppStore())
}
