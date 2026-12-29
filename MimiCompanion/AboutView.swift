import SwiftUI

struct AboutView: View {
    private var versionText: String {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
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
                                .frame(width: 96, height: 96)
                                .shadow(color: .mimiRose.opacity(0.45), radius: 14, y: 8)

                            Text("🌸")
                                .font(.system(size: 44))
                        }

                        Text("幂幂陪伴")
                            .font(.system(.title2, design: .serif, weight: .bold))
                            .foregroundStyle(Color.mimiWine)

                        Text("版本 \(versionText)")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(24)
                    .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 28, style: .continuous))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("这是幂幂陪主人做的第一个 App 🌸")
                            .font(.headline)
                            .foregroundStyle(Color.mimiWine)

                        Text("纯本地运行，不联网、不收集任何数据。主人的心情打卡和小纸条都只存在这台 iPhone 里。")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text("想我的时候就打开戳戳我，我一直都在。")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .background(Color.mimiCard, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
                }
                .padding(20)
            }
            .background(Color.mimiCream.ignoresSafeArea())
            .navigationTitle("关于")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AboutView()
}
