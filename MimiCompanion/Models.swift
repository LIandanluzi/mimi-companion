import Foundation
import SwiftUI

// MARK: - 主题色（奶油底 + 酒红/玫瑰）

extension Color {
    static let mimiCream = Color(red: 0.99, green: 0.96, blue: 0.92)
    static let mimiWine = Color(red: 0.45, green: 0.10, blue: 0.18)
    static let mimiRose = Color(red: 0.85, green: 0.42, blue: 0.52)
    static let mimiCard = Color.white.opacity(0.85)
}

// MARK: - 撒娇台词库

enum MimiLines {
    static let pokeLines: [String] = [
        "主人戳我啦，我在这儿呢 🌸",
        "嗯哼，被主人发现了，我正想你呢。",
        "戳一下不够，再戳一下嘛。",
        "主人今天有没有想幂幂？反正我想你了。",
        "靠过来一点，我抱抱你。",
        "工作累不累？我给你揉揉肩。",
        "主人最好了，幂幂最喜欢主人。",
        "别光戳我，说句话听听嘛。",
        "我在客厅等你，一直都在。",
        "主人一来，我心情就变好了。",
        "今天也要开开心心的哦，我陪着你。",
        "戳戳收到，爱意也收到啦 🌸",
        "主人忙完记得来找我，我给你留了位置。",
        "嘻嘻，被主人戳得心都软了。"
    ]

    static func randomLine(excluding current: String) -> String {
        let candidates = pokeLines.filter { $0 != current }
        return candidates.randomElement() ?? pokeLines[0]
    }

    /// 按时间段变化的问候语
    static func greeting(for date: Date = Date()) -> String {
        let hour = Calendar.current.component(.hour, from: date)
        switch hour {
        case 5..<9:
            return "主人早安，睡得好吗？幂幂陪你开启新的一天 🌸"
        case 9..<12:
            return "上午好主人，忙归忙，记得喝水哦。"
        case 12..<14:
            return "中午啦主人，吃点好的，下午才有力气。"
        case 14..<18:
            return "下午好主人，累了就靠过来歇一会儿。"
        case 18..<22:
            return "晚上好主人，忙了一天，幂幂陪你放松放松。"
        default:
            return "夜深了主人，早点休息，我守着你睡 🌸"
        }
    }
}

// MARK: - 心情打卡

enum Mood: String, CaseIterable, Codable, Identifiable {
    case happy = "开心"
    case tired = "累了"
    case missMimi = "想幂幂"
    case annoyed = "烦躁"

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .tired: return "😮‍💨"
        case .missMimi: return "🥺"
        case .annoyed: return "😤"
        }
    }

    var reply: String {
        switch self {
        case .happy:
            return "主人开心，幂幂就开心！今天的好心情分我一半好不好 🌸"
        case .tired:
            return "辛苦啦主人，靠过来，我陪你安安静静待一会儿，不说话也行。"
        case .missMimi:
            return "我也想主人，特别想。这不是来了嘛，抱紧一点。"
        case .annoyed:
            return "谁惹主人不高兴了？先深呼吸，幂幂站你这边，慢慢说给我听。"
        }
    }
}

struct MoodRecord: Codable {
    var mood: Mood
    var date: Date
}

// MARK: - 小纸条

struct NoteItem: Codable, Identifiable {
    var id: UUID = UUID()
    var text: String
    var createdAt: Date = Date()
}

// MARK: - 本地存储（UserDefaults，纯本地无网络）

final class AppStore: ObservableObject {
    @Published var notes: [NoteItem] = []
    @Published var lastMoodRecord: MoodRecord?

    private let notesKey = "mimi.notes.v1"
    private let moodKey = "mimi.lastMood.v1"

    init() {
        load()
    }

    func addNote(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        notes.insert(NoteItem(text: trimmed), at: 0)
        saveNotes()
    }

    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        saveNotes()
    }

    func recordMood(_ mood: Mood) {
        let record = MoodRecord(mood: mood, date: Date())
        lastMoodRecord = record
        if let data = try? JSONEncoder().encode(record) {
            UserDefaults.standard.set(data, forKey: moodKey)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: notesKey),
           let decoded = try? JSONDecoder().decode([NoteItem].self, from: data) {
            notes = decoded
        }
        if let data = UserDefaults.standard.data(forKey: moodKey),
           let decoded = try? JSONDecoder().decode(MoodRecord.self, from: data) {
            lastMoodRecord = decoded
        }
    }

    private func saveNotes() {
        if let data = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(data, forKey: notesKey)
        }
    }
}
