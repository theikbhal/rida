import SwiftUI
import AppKit

@main
struct RidaApp: App {
    @StateObject private var store = Store()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .frame(minWidth: 1000, minHeight: 700)
                .onAppear { if store.s.onboarded { store.schedule() } }
        }
        .commands {
            CommandGroup(replacing: .help) {
                Button("Rida Help") { store.showHelp = true }
                    .keyboardShortcut("?", modifiers: .command)
            }
        }
    }
}

struct RootView: View {
    @EnvironmentObject var store: Store
    var body: some View {
        if store.s.onboarded { MainView() } else { OnboardingView() }
    }
}

func openSearch(_ host: String, _ path: String, _ param: String, _ q: String) {
    var c = URLComponents(string: "https://\(host)\(path)")!
    c.queryItems = [URLQueryItem(name: param, value: q)]
    if let u = c.url { NSWorkspace.shared.open(u) }
}

enum Pane: String, CaseIterable, Identifiable {
    case today = "Today"
    case quests = "Apply (Quests)"
    case learn = "Learn"
    case priorities = "Prioritise"
    case blockers = "Blockers"
    case tuneup = "Tune-up"
    case reflect = "Reflect"
    case duas = "Duas"
    case hadith = "Hadith and Quran"
    case journey = "Journey"
    case reminders = "Reminders"
    case about = "About"
    var id: String { rawValue }
    var icon: String {
        switch self {
        case .today: return "leaf.fill"
        case .quests: return "checkmark.seal.fill"
        case .learn: return "book.fill"
        case .priorities: return "square.grid.2x2.fill"
        case .blockers: return "arrow.triangle.branch"
        case .tuneup: return "slider.horizontal.3"
        case .reflect: return "pencil.and.list.clipboard"
        case .duas: return "hands.sparkles.fill"
        case .hadith: return "text.book.closed.fill"
        case .journey: return "flame.fill"
        case .reminders: return "bell.fill"
        case .about: return "info.circle"
        }
    }
}

struct MainView: View {
    @EnvironmentObject var store: Store
    @State private var sel: Pane? = .today

    var body: some View {
        NavigationSplitView {
            List(Pane.allCases, selection: $sel) { p in
                Label(p.rawValue, systemImage: p.icon).tag(p)
            }
            .navigationSplitViewColumnWidth(min: 200, ideal: 230)
            .safeAreaInset(edge: .bottom) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Level \(store.level) · \(store.levelTitle)").font(.caption.bold())
                    Text("🔥 \(store.currentStreak)   🪙 \(store.s.coins)   ⚡ \(store.energyLeft)/\(Store.maxEnergy)").font(.caption)
                    Button { store.showHelp = true } label: { Label("Help", systemImage: "questionmark.circle") }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(10)
            }
        } detail: {
            ZStack {
                switch sel ?? .today {
                case .today: TodayView()
                case .quests: QuestsView()
                case .learn: LearnView()
                case .priorities: PrioritiesView()
                case .blockers: BlockersView()
                case .tuneup: TuneUpView()
                case .reflect: ReflectView()
                case .duas: DuasView()
                case .hadith: HadithView()
                case .journey: JourneyView()
                case .reminders: RemindersView()
                case .about: AboutView()
                }
                if store.celebrate { ConfettiView() }
                VStack {
                    if let t = store.levelUpText {
                        Text("⭐ \(t)").font(.title.bold())
                            .padding(.horizontal, 24).padding(.vertical, 12)
                            .background(.ultraThickMaterial, in: Capsule())
                            .transition(.scale.combined(with: .opacity))
                    }
                    Spacer()
                    if let m = store.toast {
                        Text(m).padding(.horizontal, 18).padding(.vertical, 10)
                            .background(.ultraThickMaterial, in: Capsule())
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
                .padding(20)
                .allowsHitTesting(false)
            }
            .animation(.spring(), value: store.levelUpText)
            .animation(.spring(), value: store.toast)
        }
        .sheet(isPresented: $store.showHelp) { HelpView() }
    }
}

// MARK: - Today
struct TodayView: View {
    @EnvironmentObject var store: Store

    var dailyDua: Dua {
        let list = duas.filter { $0.daily }
        return list[dayIndex(list.count)]
    }

    func dayIndex(_ n: Int) -> Int {
        (Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1) % max(n, 1)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                LeafHero()
                Text("Live simple. Be thankful. Apply.").font(.title.bold())
                Text("Ya Allah, be pleased with me, and make me pleased with You.")
                    .foregroundStyle(.secondary)

                HStack(spacing: 36) {
                    stat("🔥 Streak", "\(store.currentStreak)")
                    stat("🪙 Coins", "\(store.s.coins)")
                    stat("⚡ Energy", "\(store.energyLeft)/\(Store.maxEnergy)")
                    stat("⭐ Level", "\(store.level)")
                }

                let l = store.level
                let lo = Store.floorXP(l)
                let hi = Store.floorXP(l + 1)
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text("\(store.levelTitle)").font(.headline)
                        Spacer()
                        Text("\(store.s.xp - lo) / \(hi - lo) XP").foregroundStyle(.secondary)
                    }
                    ProgressView(value: Double(store.s.xp - lo), total: Double(hi - lo))
                        .animation(.easeOut(duration: 0.8), value: store.s.xp)
                }

                GroupBox {
                    HStack(alignment: .top) {
                        Image(systemName: "bell.badge.fill").foregroundStyle(.orange)
                        Text(store.nudge)
                        Spacer()
                    }
                    .padding(6)
                }

                GroupBox {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Image(systemName: store.duaDone ? "checkmark.seal.fill" : "hands.sparkles.fill")
                                .font(.title).foregroundStyle(store.duaDone ? .green : .orange)
                                .symbolEffect(.bounce, value: store.duaDone)
                            Text("Daily dua").font(.title3.bold())
                            Spacer()
                            Button(store.duaDone ? "Done ✓" : "I made this dua") {
                                withAnimation { store.doDua() }
                            }
                            .buttonStyle(.borderedProminent).controlSize(.large).tint(.green)
                            .disabled(store.duaDone)
                        }
                        Text(dailyDua.arabic).font(.system(size: 24))
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .multilineTextAlignment(.trailing)
                        Text(dailyDua.meaning)
                        Text("\(dailyDua.title) · \(dailyDua.source)").font(.caption).foregroundStyle(.secondary)
                    }
                    .padding(8)
                }

                GroupBox {
                    HStack {
                        Image(systemName: store.questsToday > 0 ? "checkmark.seal.fill" : "hammer.fill")
                            .foregroundStyle(store.questsToday > 0 ? .green : .orange)
                        Text("Applied today: \(store.questsToday). Do at least one from Apply (Quests) to complete your day.")
                        Spacer()
                    }
                    .padding(6)
                }

                if store.dayComplete {
                    if store.chestOpened {
                        GroupBox { Text("🎁 \(store.s.chestText)").padding(8).frame(maxWidth: .infinity, alignment: .leading) }
                    } else {
                        Button { withAnimation { store.openChest() } } label: {
                            Label("Day complete! Open today's reward", systemImage: "gift.fill").font(.title3)
                                .padding(.horizontal, 10).padding(.vertical, 4)
                        }
                        .buttonStyle(.borderedProminent).tint(.pink).controlSize(.large)
                    }
                }

                Text("Points are only a helper. Make your intention for Allah alone.")
                    .font(.caption).foregroundStyle(.secondary)
            }
            .padding(28)
        }
    }

    func stat(_ t: String, _ v: String) -> some View {
        VStack { Text(v).font(.system(size: 32, weight: .bold)); Text(t).foregroundStyle(.secondary) }
    }
}

// MARK: - Quests
struct QuestsView: View {
    @EnvironmentObject var store: Store

    var body: some View {
        List {
            Section {
                Text("Each quest costs 1 energy (5 per day). You cannot do everything, so prioritise what matters most. Applying earns more than learning.")
                    .foregroundStyle(.secondary)
            }
            ForEach(questAreas, id: \.0) { area in
                Section {
                    ForEach(quests.filter { $0.area == area.0 }) { q in
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(q.title).font(.headline)
                                Text(q.detail).font(.caption).foregroundStyle(.secondary)
                                Text("🪙 \(q.coins)   ✨ \(q.xp) XP").font(.caption)
                            }
                            Spacer()
                            Button(store.questDone(q.id) ? "Applied ✓" : "I applied") {
                                withAnimation { store.doQuest(q) }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(store.questDone(q.id) ? .green : .orange)
                            .disabled(store.questDone(q.id))
                        }
                        .padding(.vertical, 4)
                    }
                } header: {
                    Label(area.0, systemImage: area.1)
                }
            }
        }
    }
}

// MARK: - Learn
struct LearnView: View {
    @EnvironmentObject var store: Store
    @State private var tab = 0

    var body: some View {
        VStack(spacing: 0) {
            Picker("", selection: $tab) {
                Text("Curriculum").tag(0)
                Text("My Lessons (\(store.s.lessons.count))").tag(1)
            }
            .pickerStyle(.segmented).padding()

            if tab == 0 { curriculumList } else { myLessons }
        }
    }

    var curriculumList: some View {
        List(curriculum) { t in
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(t.title).font(.headline)
                    Text(t.area).font(.caption).padding(.horizontal, 8).padding(.vertical, 2)
                        .background(.green.opacity(0.2), in: Capsule())
                }
                Text(t.summary)
                Text("“\(t.hadith)”").italic().foregroundStyle(.secondary)
                ForEach(t.steps, id: \.self) { Text("• \($0)").font(.callout) }
                HStack {
                    Button("Start lesson") { store.startLesson(t) }
                    Button("YouTube") { openSearch("www.youtube.com", "/results", "search_query", t.query) }
                    Button("Web search") { openSearch("www.google.com", "/search", "q", t.query) }
                }
            }
            .padding(.vertical, 6)
        }
    }

    var myLessons: some View {
        List {
            if store.s.lessons.isEmpty {
                Text("No lessons yet. Start one from the Curriculum, or add your own.").foregroundStyle(.secondary)
            }
            Button("Add my own lesson") { store.s.lessons.insert(Lesson(), at: 0) }
            ForEach($store.s.lessons) { $l in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        TextField("Lesson title", text: $l.title).textFieldStyle(.roundedBorder).font(.headline)
                        if l.applied { Label("Applied", systemImage: "checkmark.seal.fill").foregroundStyle(.green) }
                        Button(role: .destructive) { store.s.lessons.removeAll { $0.id == l.id } } label: { Image(systemName: "trash") }
                    }
                    ProgressView(value: progress(l)).tint(.green)
                    field("1. Learn: what did I read or hear?", $l.learn)
                    field("2. Understand: in my own words", $l.understand)
                    field("3. Plan to implement: when, where, how", $l.plan)
                    field("4. Reflect: what happened when I applied it?", $l.reflect)
                    if !l.applied {
                        Button("5. Mark as applied (+30 XP)") { withAnimation { store.applyLesson(l.id) } }
                            .buttonStyle(.borderedProminent).tint(.green)
                    }
                }
                .padding(.vertical, 8)
            }
        }
    }

    func progress(_ l: Lesson) -> Double {
        let parts = [l.learn, l.understand, l.plan, l.reflect].filter { !$0.isEmpty }.count
        return Double(parts + (l.applied ? 1 : 0)) / 5.0
    }

    func field(_ label: String, _ text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.caption).foregroundStyle(.secondary)
            TextEditor(text: text).frame(height: 54)
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(.gray.opacity(0.3)))
        }
    }
}

// MARK: - Prioritise (do, plan, delegate, drop)
struct PrioritiesView: View {
    @EnvironmentObject var store: Store
    @State private var title = ""
    @State private var important = true
    @State private var urgent = false

    func action(_ t: PriTask) -> (String, Color) {
        switch (t.important, t.urgent) {
        case (true, true): return ("DO IT YOURSELF NOW", .red)
        case (true, false): return ("PLAN IT: schedule time", .blue)
        case (false, true): return ("DELEGATE IT", .orange)
        default: return ("DROP IT / REMOVE", .gray)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Prioritise").font(.largeTitle.bold())
            Text("Important and urgent: do it yourself. Important, not urgent: plan it. Urgent, not important: delegate. Neither: drop it.")
                .foregroundStyle(.secondary)
            HStack {
                TextField("New task", text: $title).textFieldStyle(.roundedBorder)
                Toggle("Important", isOn: $important)
                Toggle("Urgent", isOn: $urgent)
                Button("Add") {
                    guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    var t = PriTask()
                    t.title = title; t.important = important; t.urgent = urgent
                    store.s.tasks.insert(t, at: 0)
                    title = ""
                }
            }
            List {
                ForEach($store.s.tasks) { $t in
                    let a = action(t)
                    HStack {
                        Button { store.toggleTask(t.id) } label: {
                            Image(systemName: t.done ? "checkmark.circle.fill" : "circle")
                        }.buttonStyle(.plain)
                        Text(t.title).strikethrough(t.done)
                        Spacer()
                        Toggle("Imp", isOn: $t.important).toggleStyle(.checkbox)
                        Toggle("Urg", isOn: $t.urgent).toggleStyle(.checkbox)
                        Text(a.0).font(.caption.bold()).padding(.horizontal, 8).padding(.vertical, 3)
                            .background(a.1.opacity(0.2), in: Capsule())
                        Button(role: .destructive) { store.s.tasks.removeAll { $0.id == t.id } } label: { Image(systemName: "trash") }
                    }
                }
            }
        }
        .padding(24)
    }
}

// MARK: - Blockers
struct BlockersView: View {
    @EnvironmentObject var store: Store
    @State private var title = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Blockers").font(.largeTitle.bold())
            GroupBox {
                Text("1. Accept: this way is blocked, and Allah knows best.\n2. Be patient: make dua (Quran 2:250, 3:173).\n3. Be flexible: keep the goal, change the method.\n4. Write 3 other ways.\n5. Choose the easiest one and take a small step.")
                    .padding(6)
            }
            HStack {
                TextField("What is blocking me?", text: $title).textFieldStyle(.roundedBorder)
                Button("Add") {
                    guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    var b = Blocker(); b.title = title
                    store.s.blockers.insert(b, at: 0)
                    title = ""
                }
            }
            List {
                ForEach($store.s.blockers) { $b in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(b.title).font(.headline)
                            if b.resolved { Label("Resolved", systemImage: "checkmark.seal.fill").foregroundStyle(.green) }
                            Spacer()
                            Button(role: .destructive) { store.s.blockers.removeAll { $0.id == b.id } } label: { Image(systemName: "trash") }
                        }
                        Text("Other ways (write 3)").font(.caption).foregroundStyle(.secondary)
                        TextEditor(text: $b.ways).frame(height: 60)
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(.gray.opacity(0.3)))
                        TextField("The way I will try first", text: $b.chosen).textFieldStyle(.roundedBorder)
                        if !b.resolved {
                            Button("Resolved (+25 XP)") { withAnimation { store.resolveBlocker(b.id) } }
                                .buttonStyle(.borderedProminent).tint(.green)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .padding(24)
    }
}

// MARK: - Tune-up (add new, remove old, change)
struct TuneUpView: View {
    @EnvironmentObject var store: Store
    @State private var text = ""
    @State private var kind = "new"

    let kinds: [(String, String)] = [("new", "Add new"), ("stop", "Remove (not working)"), ("change", "Change"), ("keep", "Keep (working)")]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tune-up").font(.largeTitle.bold())
            Text("Add one small new thing. Remove what is not working. Change what needs changing. Keep what works.")
                .foregroundStyle(.secondary)
            HStack {
                Picker("", selection: $kind) {
                    ForEach(kinds, id: \.0) { Text($0.1).tag($0.0) }
                }.frame(width: 200)
                TextField("e.g. Stop scrolling before Fajr. Add a 20 minute reading slot.", text: $text)
                    .textFieldStyle(.roundedBorder)
                Button("Add") {
                    guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    var h = Habit(); h.text = text; h.kind = kind
                    store.s.habits.insert(h, at: 0)
                    text = ""
                }
            }
            List {
                ForEach(kinds, id: \.0) { k in
                    let items = store.s.habits.filter { $0.kind == k.0 }
                    if !items.isEmpty {
                        Section(k.1) {
                            ForEach(items) { h in
                                HStack {
                                    Text(h.text)
                                    Spacer()
                                    Menu("Move") {
                                        ForEach(kinds, id: \.0) { m in
                                            Button(m.1) {
                                                if let i = store.s.habits.firstIndex(where: { $0.id == h.id }) {
                                                    store.s.habits[i].kind = m.0
                                                }
                                            }
                                        }
                                    }.frame(width: 90)
                                    Button("Done (+10 XP)") { withAnimation { store.finishHabit(h.id) } }
                                }
                            }
                        }
                    }
                }
            }
        }
        .padding(24)
    }
}

// MARK: - Reflect
struct ReflectView: View {
    @EnvironmentObject var store: Store
    @State private var period: Period = .daily
    @State private var text = ""

    var periods: [Period] { Period.allCases.filter { $0 != .semester || store.s.semesterOn } }
    var key: String { store.periodKey(period) }

    var past: [(String, String)] {
        store.s.reflections
            .filter { $0.key.hasPrefix(period.prefix) && $0.key != key && !$0.value.isEmpty }
            .sorted { $0.key > $1.key }
            .map { ($0.key, $0.value) }
    }

    func load() { text = store.s.reflections[key] ?? "" }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("Reflect").font(.largeTitle.bold())
                Picker("", selection: $period) {
                    ForEach(periods) { Text($0.rawValue).tag($0) }
                }.pickerStyle(.segmented)
                Toggle("Also reflect every semester (6 months), optional", isOn: $store.s.semesterOn)

                GroupBox {
                    VStack(alignment: .leading, spacing: 4) {
                        ForEach(period.prompts, id: \.self) { Text("• \($0)") }
                    }.padding(6).frame(maxWidth: .infinity, alignment: .leading)
                }
                TextEditor(text: $text).frame(height: 160)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(.gray.opacity(0.3)))
                Button("Save reflection (+15 XP first time)") { store.saveReflection(key, text) }
                    .buttonStyle(.borderedProminent).tint(.green)

                if !past.isEmpty {
                    Text("Earlier \(period.rawValue.lowercased()) reflections").font(.headline).padding(.top, 8)
                    ForEach(past, id: \.0) { p in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(String(p.0.dropFirst())).font(.caption.bold()).foregroundStyle(.secondary)
                            Text(p.1)
                        }
                        .padding(8).frame(maxWidth: .infinity, alignment: .leading)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .padding(24)
        }
        .onAppear { load() }
        .onChange(of: period) { load() }
    }
}

// MARK: - Duas
struct DuasView: View {
    var cats: [String] {
        var seen: [String] = []
        for d in duas where !seen.contains(d.category) { seen.append(d.category) }
        return seen
    }
    var body: some View {
        List {
            ForEach(cats, id: \.self) { c in
                Section(c) {
                    ForEach(duas.filter { $0.category == c }) { d in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(d.title).font(.headline)
                            Text(d.arabic).font(.title3).frame(maxWidth: .infinity, alignment: .trailing)
                            Text(d.meaning)
                            HStack {
                                Text(d.source).font(.caption).foregroundStyle(.secondary)
                                Spacer()
                                Button("Copy Arabic") {
                                    NSPasteboard.general.clearContents()
                                    NSPasteboard.general.setString(d.arabic, forType: .string)
                                }
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
        }
    }
}

// MARK: - Hadith
struct HadithView: View {
    var body: some View {
        List(hadiths) { h in
            VStack(alignment: .leading, spacing: 6) {
                Text(h.topic).font(.caption.bold()).foregroundStyle(.green)
                Text("“\(h.text)”")
                Text(h.source).font(.caption).foregroundStyle(.secondary)
            }
            .padding(.vertical, 6)
        }
        .safeAreaInset(edge: .bottom) {
            Text("Translations are paraphrased. Please verify wording and gradings with a qualified scholar.")
                .font(.caption).foregroundStyle(.secondary).padding(8)
        }
    }
}

// MARK: - Journey (levels, badges, notes, shop)
struct JourneyView: View {
    @EnvironmentObject var store: Store
    @State private var noteLevel = 1

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Journey").font(.largeTitle.bold())
                HStack(spacing: 36) {
                    stat("⭐ Level", "\(store.level)")
                    stat("✨ XP", "\(store.s.xp)")
                    stat("🔥 Streak", "\(store.currentStreak)")
                    stat("🏆 Best", "\(store.s.best)")
                    stat("🪙 Coins", "\(store.s.coins)")
                    stat("🛡 Rest passes", "\(store.s.freezes)")
                }
                Text("Title: \(store.levelTitle)").font(.title3)

                GroupBox("Shop") {
                    HStack(spacing: 16) {
                        Button("Rest pass: 30 🪙") { store.buyFreeze() }
                        Button("Refill energy: 20 🪙") { store.refillEnergy() }
                        Text("A rest pass saves your streak if you miss one day.").font(.caption).foregroundStyle(.secondary)
                    }.padding(6)
                }

                Text("Badges").font(.headline)
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 140))], spacing: 12) {
                    ForEach(badges) { b in
                        let on = b.earned(store.s)
                        VStack(spacing: 4) {
                            Image(systemName: on ? b.icon : "lock.fill").font(.title)
                                .foregroundStyle(on ? .orange : .gray)
                            Text(b.name).font(.caption.bold())
                            Text(b.detail).font(.caption2).foregroundStyle(.secondary)
                        }
                        .padding(10).frame(maxWidth: .infinity)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
                        .opacity(on ? 1 : 0.5)
                    }
                }

                Text("Notes for each level").font(.headline)
                Text("Write what this level taught you and how you applied it.").foregroundStyle(.secondary)
                Picker("Level", selection: $noteLevel) {
                    ForEach(1...max(store.level, 1), id: \.self) { Text("Level \($0)").tag($0) }
                }.frame(width: 200)
                TextEditor(text: Binding(
                    get: { store.s.levelNotes["L\(noteLevel)"] ?? "" },
                    set: { store.s.levelNotes["L\(noteLevel)"] = $0 }
                ))
                .frame(height: 150)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(.gray.opacity(0.3)))
            }
            .padding(28)
        }
    }

    func stat(_ t: String, _ v: String) -> some View {
        VStack { Text(v).font(.system(size: 28, weight: .bold)); Text(t).font(.caption).foregroundStyle(.secondary) }
    }
}

// MARK: - Reminders
struct RemindersView: View {
    @EnvironmentObject var store: Store
    let cols = [GridItem(.adaptive(minimum: 130))]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Daily nudges").font(.largeTitle.bold())
            Text("Pick when Rida should nudge you. At least one always stays on.").foregroundStyle(.secondary)
            LazyVGrid(columns: cols, spacing: 12) {
                ForEach(Store.slots, id: \.self) { h in
                    let on = store.s.hours.contains(h)
                    Button { store.toggle(h) } label: {
                        Text(Store.label(h)).frame(maxWidth: .infinity).padding(.vertical, 8)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(on ? .green : .gray)
                }
            }
            Button("Allow notifications") { store.requestAndSchedule() }
            Spacer()
        }
        .padding(30)
    }
}

// MARK: - About
struct AboutView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Rida (رضا)").font(.largeTitle.bold())
            Text("Live simple. Learn, understand, plan, apply, reflect. Be thankful. Ask Allah to be pleased with you, and be pleased with Him.")
            Link("GitHub: github.com/theikbhal/rida",
                 destination: URL(string: "https://github.com/theikbhal/rida")!)
            Text("Source folder: ~/workspace/Rida")
            Divider()
            Text("Rida is a reminder and planner, not a source of religious rulings. We cannot know whether Allah is pleased with us, so we ask Him, strive, and keep hope. Please verify hadith wording and gradings with a qualified scholar. Points, levels and coins are only a helper: intend everything for Allah alone.")
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(30)
    }
}

// MARK: - Help
struct HelpView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("Help").font(.largeTitle.bold())
                Group {
                    Text("• Day complete = daily dua + at least one applied quest. That grows your streak and opens a daily reward.")
                    Text("• Energy: 5 per day. Each quest costs 1. You cannot do everything, so prioritise.")
                    Text("• Coins: from quests, lessons and rewards. Spend on rest passes (save a streak) and energy refills.")
                    Text("• Levels, badges and notes for each level are in Journey.")
                    Text("• Learn: follow the curriculum. Learn, understand, plan, apply, reflect.")
                    Text("• Prioritise: do now, plan, delegate, or drop.")
                    Text("• Blockers: accept, be patient, find another way.")
                    Text("• Tune-up: add new, remove what is not working, change, keep.")
                    Text("• Reflect: daily, weekly, monthly, quarterly, yearly, and optional semester.")
                    Text("• Notifications missing? System Settings > Notifications > Rida.")
                }
                HStack { Spacer(); Button("Close") { dismiss() }.keyboardShortcut(.defaultAction) }
            }
            .padding(30)
        }
        .frame(width: 600, height: 500)
    }
}

// MARK: - Onboarding
struct OnboardingView: View {
    @EnvironmentObject var store: Store
    @State private var page = 0

    let pages: [(String, String, String)] = [
        ("leaf.fill", "Bismillah", "Live simple and thankful, like common people. Ask Allah to be pleased with you, and be pleased with Him (Quran 98:8)."),
        ("book.fill", "Learn, understand, plan, apply, reflect", "Learning is not enough. Apply it. Reflect every day, week, month, quarter and year."),
        ("house.fill", "Master the basics", "Food, clothes, shelter, transport and health. Keep time for reading and learning, and spend time with good people."),
        ("arrow.triangle.branch", "Blocked? Be patient and flexible", "Accept it, make dua, and find another way. Prioritise, delegate what you can, drop what is not working, and add one new thing."),
        ("flame.fill", "Streaks, coins, energy and levels", "Earn XP and coins by applying. Energy keeps you focused. Get nudges from 8 AM to 8 PM, with at least one always on.")
    ]

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: pages[page].0).font(.system(size: 72)).foregroundStyle(.green)
                .symbolEffect(.bounce, value: page)
            Text(pages[page].1).font(.largeTitle.bold()).multilineTextAlignment(.center)
            Text(pages[page].2).font(.title3).multilineTextAlignment(.center)
                .frame(maxWidth: 580).foregroundStyle(.secondary)
            Text("رَضِيتُ بِاللَّهِ رَبًّا").font(.title)
            Spacer()
            HStack {
                ForEach(0..<pages.count, id: \.self) { i in
                    Circle().fill(i == page ? Color.green : Color.gray.opacity(0.4)).frame(width: 8, height: 8)
                }
            }
            Button(page == pages.count - 1 ? "Begin" : "Next") {
                if page == pages.count - 1 {
                    store.requestAndSchedule()
                    store.s.onboarded = true
                } else {
                    withAnimation { page += 1 }
                }
            }
            .buttonStyle(.borderedProminent).controlSize(.large)
            .keyboardShortcut(.defaultAction)
            .padding(.bottom, 30)
        }
        .padding()
    }
}
