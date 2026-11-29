import SwiftUI
import UserNotifications

struct Lesson: Codable, Identifiable {
    var id = UUID()
    var title = ""
    var learn = ""
    var understand = ""
    var plan = ""
    var reflect = ""
    var applied = false
}

struct PriTask: Codable, Identifiable {
    var id = UUID()
    var title = ""
    var important = true
    var urgent = false
    var done = false
}

struct Habit: Codable, Identifiable {
    var id = UUID()
    var text = ""
    var kind = "new"      // keep, new, stop, change
}

struct Blocker: Codable, Identifiable {
    var id = UUID()
    var title = ""
    var ways = ""
    var chosen = ""
    var resolved = false
}

struct Saved: Codable {
    var onboarded = false
    var xp = 0
    var coins = 0
    var energy = 5
    var energyDay = ""
    var streak = 0
    var best = 0
    var daysDone = 0
    var lastComplete = ""
    var freezes = 0
    var dua = ""
    var chest = ""
    var chestText = ""
    var questDay: [String: String] = [:]
    var questTotal = 0
    var hours: [Int] = [8]
    var levelNotes: [String: String] = [:]
    var reflections: [String: String] = [:]
    var semesterOn = false
    var lessons: [Lesson] = []
    var tasks: [PriTask] = []
    var habits: [Habit] = []
    var blockers: [Blocker] = []
}

struct Badge: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let icon: String
    let earned: (Saved) -> Bool
}

let badges: [Badge] = [
    Badge(name: "3 day streak", detail: "Best streak 3", icon: "flame.fill", earned: { $0.best >= 3 }),
    Badge(name: "7 day streak", detail: "Best streak 7", icon: "flame.fill", earned: { $0.best >= 7 }),
    Badge(name: "30 day streak", detail: "Best streak 30", icon: "flame.fill", earned: { $0.best >= 30 }),
    Badge(name: "40 day streak", detail: "Best streak 40", icon: "flame.fill", earned: { $0.best >= 40 }),
    Badge(name: "First apply", detail: "1 quest applied", icon: "checkmark.seal.fill", earned: { $0.questTotal >= 1 }),
    Badge(name: "Doer", detail: "10 quests applied", icon: "hammer.fill", earned: { $0.questTotal >= 10 }),
    Badge(name: "Practitioner", detail: "50 quests applied", icon: "hammer.fill", earned: { $0.questTotal >= 50 }),
    Badge(name: "Master of basics", detail: "100 quests applied", icon: "crown.fill", earned: { $0.questTotal >= 100 }),
    Badge(name: "First lesson applied", detail: "Learn, plan, apply", icon: "book.fill", earned: { $0.lessons.filter { $0.applied }.count >= 1 }),
    Badge(name: "5 lessons applied", detail: "Learning into action", icon: "books.vertical.fill", earned: { $0.lessons.filter { $0.applied }.count >= 5 }),
    Badge(name: "Reflector", detail: "7 reflections", icon: "pencil.and.list.clipboard", earned: { $0.reflections.count >= 7 }),
    Badge(name: "Deep reflector", detail: "30 reflections", icon: "pencil.and.list.clipboard", earned: { $0.reflections.count >= 30 }),
    Badge(name: "Blocker beater", detail: "1 blocker resolved", icon: "arrow.triangle.branch", earned: { $0.blockers.filter { $0.resolved }.count >= 1 }),
    Badge(name: "Flexible", detail: "5 blockers resolved", icon: "arrow.triangle.branch", earned: { $0.blockers.filter { $0.resolved }.count >= 5 }),
    Badge(name: "Level 5", detail: "Reach level 5", icon: "star.fill", earned: { Store.levelFor($0.xp) >= 5 }),
    Badge(name: "Level 10", detail: "Reach level 10", icon: "star.circle.fill", earned: { Store.levelFor($0.xp) >= 10 })
]

enum Period: String, CaseIterable, Identifiable {
    case daily = "Daily", weekly = "Weekly", monthly = "Monthly"
    case quarterly = "Quarterly", semester = "Semester", yearly = "Yearly"
    var id: String { rawValue }
    var prefix: String {
        switch self {
        case .daily: return "D"
        case .weekly: return "W"
        case .monthly: return "M"
        case .quarterly: return "Q"
        case .semester: return "S"
        case .yearly: return "Y"
        }
    }
    var prompts: [String] {
        switch self {
        case .daily: return ["What did I learn today?", "What did I APPLY today, not just learn?", "What am I thankful for?", "What blocked me, and what other way is there?", "Is Allah pleased with how I spent today? Ask Him, and set one fix for tomorrow."]
        case .weekly: return ["What worked? Keep it.", "What is not working? Remove or change it.", "What one new thing will I add?", "Did I spend time with good people and on learning?", "What can I delegate or drop?"]
        case .monthly: return ["Which lessons did I truly apply?", "How are my food, clothes, shelter, transport and health basics?", "Where did my time and money go?", "What do I change next month?"]
        case .quarterly: return ["Which 3 goals moved forward?", "Which habit became stable?", "What did I stop because it was not working?", "What is the plan for the next 3 months?"]
        case .semester: return ["What have I learnt in the last 6 months?", "Which skills still need work?", "What does a simpler life look like for the next 6 months?"]
        case .yearly: return ["What am I thankful for this year?", "What did I apply and what did I only learn?", "What do I ask Allah to forgive, and what do I forgive myself for?", "What are my top 3 intentions for next year?"]
        }
    }
}

final class Store: ObservableObject {
    static let slots: [Int] = [8, 10, 12, 14, 16, 17, 18, 20]
    static let maxEnergy = 5
    static let titles = ["Newcomer", "Learner", "Doer", "Steady", "Simple Liver", "Grateful",
                         "Patient", "Helper", "Wise", "Content"]
    private let key = "rida.saved.v1"

    @Published var s: Saved { didSet { save() } }
    @Published var showHelp = false
    @Published var celebrate = false
    @Published var levelUpText: String? = nil
    @Published var toast: String? = nil

    init() {
        if let data = UserDefaults.standard.data(forKey: "rida.saved.v1"),
           let v = try? JSONDecoder().decode(Saved.self, from: data) {
            s = v
        } else {
            s = Saved()
        }
        if s.hours.isEmpty { s.hours = [8] }
    }

    private func save() {
        if let d = try? JSONEncoder().encode(s) { UserDefaults.standard.set(d, forKey: key) }
    }

    // MARK: Dates
    static func dayKey(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        f.locale = Locale(identifier: "en_US_POSIX")
        return f.string(from: date)
    }
    var today: String { Store.dayKey(Date()) }

    func daysSince(_ key: String) -> Int? {
        guard !key.isEmpty else { return nil }
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        f.locale = Locale(identifier: "en_US_POSIX")
        guard let d = f.date(from: key) else { return nil }
        let c = Calendar.current
        return c.dateComponents([.day], from: c.startOfDay(for: d), to: c.startOfDay(for: Date())).day
    }

    func periodKey(_ p: Period, _ d: Date = Date()) -> String {
        let c = Calendar.current
        let y = c.component(.year, from: d)
        let m = c.component(.month, from: d)
        switch p {
        case .daily: return "D" + Store.dayKey(d)
        case .weekly:
            let w = c.component(.weekOfYear, from: d)
            let wy = c.component(.yearForWeekOfYear, from: d)
            return String(format: "W%04d-%02d", wy, w)
        case .monthly: return String(format: "M%04d-%02d", y, m)
        case .quarterly: return "Q\(y)-\((m - 1) / 3 + 1)"
        case .semester: return "S\(y)-\(m <= 6 ? 1 : 2)"
        case .yearly: return "Y\(y)"
        }
    }

    // MARK: Status
    var duaDone: Bool { s.dua == today }
    var dayComplete: Bool { s.lastComplete == today }
    var chestOpened: Bool { s.chest == today }
    var questsToday: Int { s.questDay.values.filter { $0 == today }.count }
    func questDone(_ id: String) -> Bool { s.questDay[id] == today }
    var energyLeft: Int { s.energyDay == today ? s.energy : Store.maxEnergy }

    var currentStreak: Int {
        guard let gap = daysSince(s.lastComplete) else { return 0 }
        if gap <= 1 { return s.streak }
        if gap == 2 && s.freezes > 0 { return s.streak }
        return 0
    }

    // MARK: Levels
    static func levelFor(_ xp: Int) -> Int { Int(sqrt(Double(xp) / 50.0)) + 1 }
    static func floorXP(_ level: Int) -> Int { 50 * (level - 1) * (level - 1) }
    var level: Int { Store.levelFor(s.xp) }
    var levelTitle: String { Store.titles[min(level - 1, Store.titles.count - 1)] }

    func addXP(_ n: Int) {
        let before = level
        s.xp += n
        if level > before {
            levelUpText = "Level \(level): \(levelTitle)"
            fireConfetti()
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) { self.levelUpText = nil }
        }
    }

    func fireConfetti() {
        celebrate = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.2) { self.celebrate = false }
    }

    func flash(_ msg: String) {
        toast = msg
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.6) { self.toast = nil }
    }

    // MARK: Daily dua, quests, day completion
    func doDua() {
        guard s.dua != today else { return }
        s.dua = today
        s.coins += 5
        addXP(10)
        checkDay()
    }

    private func spendEnergy() -> Bool {
        if s.energyDay != today { s.energyDay = today; s.energy = Store.maxEnergy }
        guard s.energy > 0 else { return false }
        s.energy -= 1
        return true
    }

    func doQuest(_ q: Quest) {
        guard !questDone(q.id) else { return }
        guard spendEnergy() else {
            flash("No energy left today. Rest, and prioritise. Or refill with coins in Journey.")
            return
        }
        s.questDay[q.id] = today
        s.questTotal += 1
        s.coins += q.coins
        addXP(q.xp)
        flash("Applied: +\(q.coins) coins, +\(q.xp) XP")
        checkDay()
    }

    private func checkDay() {
        guard duaDone, questsToday >= 1, s.lastComplete != today else { return }
        if let gap = daysSince(s.lastComplete) {
            if gap == 1 { s.streak += 1 }
            else if gap == 2 && s.freezes > 0 { s.freezes -= 1; s.streak += 1 }
            else { s.streak = 1 }
        } else {
            s.streak = 1
        }
        s.best = max(s.best, s.streak)
        s.daysDone += 1
        s.lastComplete = today
        addXP(20)
        fireConfetti()
    }

    func openChest() {
        guard dayComplete, s.chest != today else { return }
        s.chest = today
        let c = Int.random(in: 10...30)
        s.coins += c
        s.chestText = "+\(c) coins. " + (nudgeNotifications.randomElement() ?? "")
        addXP(Int.random(in: 10...25))
        fireConfetti()
    }

    // MARK: Shop
    func buyFreeze() {
        guard s.coins >= 30, s.freezes < 3 else { flash("Need 30 coins (max 3 rest passes)."); return }
        s.coins -= 30
        s.freezes += 1
        flash("Rest pass added. It protects your streak if you miss one day.")
    }

    func refillEnergy() {
        guard s.coins >= 20, energyLeft < Store.maxEnergy else { flash("Need 20 coins and less than full energy."); return }
        s.coins -= 20
        s.energyDay = today
        s.energy = Store.maxEnergy
        flash("Energy refilled.")
    }

    // MARK: Learn
    func startLesson(_ t: Topic) {
        var l = Lesson()
        l.title = t.title
        l.learn = t.summary
        l.plan = t.steps.map { "- " + $0 }.joined(separator: "\n")
        s.lessons.insert(l, at: 0)
        flash("Lesson added to My Lessons.")
    }

    func applyLesson(_ id: UUID) {
        guard let i = s.lessons.firstIndex(where: { $0.id == id }), !s.lessons[i].applied else { return }
        s.lessons[i].applied = true
        s.coins += 10
        addXP(30)
        fireConfetti()
        flash("Lesson applied: +30 XP, +10 coins. Applying is what counts.")
    }

    // MARK: Priorities
    func toggleTask(_ id: UUID) {
        guard let i = s.tasks.firstIndex(where: { $0.id == id }) else { return }
        s.tasks[i].done.toggle()
        if s.tasks[i].done { s.coins += 5; addXP(10) }
    }

    // MARK: Tune-up
    func finishHabit(_ id: UUID) {
        s.habits.removeAll { $0.id == id }
        s.coins += 5
        addXP(10)
        flash("Done. Good change.")
    }

    // MARK: Blockers
    func resolveBlocker(_ id: UUID) {
        guard let i = s.blockers.firstIndex(where: { $0.id == id }), !s.blockers[i].resolved else { return }
        s.blockers[i].resolved = true
        s.coins += 10
        addXP(25)
        fireConfetti()
        flash("Blocker resolved: +25 XP, +10 coins.")
    }

    // MARK: Reflection
    func saveReflection(_ key: String, _ text: String) {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let isNew = (s.reflections[key] ?? "").isEmpty
        s.reflections[key] = clean
        if isNew && clean.count >= 10 {
            s.coins += 5
            addXP(15)
            flash("Reflection saved: +15 XP, +5 coins.")
        } else {
            flash("Saved.")
        }
    }

    // MARK: Nudge
    var nudge: String {
        let hour = Calendar.current.component(.hour, from: Date())
        if !duaDone { return "Start with dua. Ask Allah to be pleased with you and make you pleased with Him." }
        if questsToday == 0 { return "Apply one small thing today: cook, walk, read, tidy, or help someone." }
        if s.blockers.contains(where: { !$0.resolved }) { return "You have a blocker. Accept it, then pick one other way and take one step." }
        if hour >= 18 && (s.reflections[periodKey(.daily)] ?? "").isEmpty { return "Take 2 minutes to reflect on today." }
        if s.habits.isEmpty { return "Is something not working? Add it to Tune-up: remove it or change it. Add one small new thing." }
        if dayComplete { return "Alhamdulillah. Do not overdo it. Keep it simple and steady." }
        return "Keep going, one small step at a time."
    }

    // MARK: Notifications (minimum one)
    func requestAndSchedule() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { _, _ in
            self.schedule()
        }
    }

    func schedule() {
        let c = UNUserNotificationCenter.current()
        c.removeAllPendingNotificationRequests()
        for h in s.hours {
            let content = UNMutableNotificationContent()
            content.title = "Rida 🌱"
            content.body = nudgeNotifications[h % nudgeNotifications.count]
            content.sound = .default
            var dc = DateComponents()
            dc.hour = h
            dc.minute = 0
            let trigger = UNCalendarNotificationTrigger(dateMatching: dc, repeats: true)
            c.add(UNNotificationRequest(identifier: "rida-\(h)", content: content, trigger: trigger))
        }
    }

    func toggle(_ h: Int) {
        if s.hours.contains(h) {
            if s.hours.count > 1 { s.hours.removeAll { $0 == h } }
        } else {
            s.hours.append(h)
            s.hours.sort()
        }
        schedule()
    }

    static func label(_ h: Int) -> String {
        let suffix = h >= 12 ? "PM" : "AM"
        let n = h % 12 == 0 ? 12 : h % 12
        return "\(n):00 \(suffix)"
    }
}
