import Foundation

// MARK: Duas
struct Dua: Identifiable {
    let id = UUID()
    let category: String
    let title: String
    let arabic: String
    let meaning: String
    let source: String
    let daily: Bool
}

let duas: [Dua] = [
    Dua(category: "Pleased with Allah (Rida)", title: "I am pleased with Allah",
        arabic: "رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ نَبِيًّا",
        meaning: "I am pleased with Allah as my Lord, with Islam as my religion, and with Muhammad as my Prophet.",
        source: "Sahih Muslim 1884, Abu Dawud 1529", daily: true),
    Dua(category: "Pleased with Allah (Rida)", title: "Contentment after the decree",
        arabic: "وَأَسْأَلُكَ الرِّضَا بَعْدَ الْقَضَاءِ",
        meaning: "And I ask You for contentment after the decree.",
        source: "An-Nasa'i 1305 (part of a longer dua)", daily: true),
    Dua(category: "Pleased with Allah (Rida)", title: "Be pleased with me (my own words)",
        arabic: "اللَّهُمَّ ارْضَ عَنِّي وَاجْعَلْنِي رَاضِيًا عَنْكَ",
        meaning: "Ya Allah, be pleased with me, and make me pleased with You and with what You decree. I am happy with You. Forgive my shortcomings.",
        source: "Personal dua (not a hadith text)", daily: true),
    Dua(category: "Improve and learn", title: "Deen, dunya, akhirah",
        arabic: "اللَّهُمَّ أَصْلِحْ لِي دِينِي الَّذِي هُوَ عِصْمَةُ أَمْرِي، وَأَصْلِحْ لِي دُنْيَايَ الَّتِي فِيهَا مَعَاشِي، وَأَصْلِحْ لِي آخِرَتِي الَّتِي فِيهَا مَعَادِي، وَاجْعَلِ الْحَيَاةَ زِيَادَةً لِي فِي كُلِّ خَيْرٍ",
        meaning: "O Allah, set right my religion, my worldly life and my hereafter, and make life an increase for me in every good.",
        source: "Sahih Muslim 2720", daily: true),
    Dua(category: "Improve and learn", title: "Benefit me from what I learn",
        arabic: "اللَّهُمَّ انْفَعْنِي بِمَا عَلَّمْتَنِي، وَعَلِّمْنِي مَا يَنْفَعُنِي، وَزِدْنِي عِلْمًا",
        meaning: "O Allah, benefit me with what You taught me, teach me what benefits me, and increase me in knowledge.",
        source: "Tirmidhi 3599, Ibn Majah 251", daily: true),
    Dua(category: "Improve and learn", title: "Increase me in knowledge",
        arabic: "رَبِّ زِدْنِي عِلْمًا",
        meaning: "My Lord, increase me in knowledge.",
        source: "Quran 20:114", daily: false),
    Dua(category: "Improve and learn", title: "Ease my task",
        arabic: "رَبِّ اشْرَحْ لِي صَدْرِي وَيَسِّرْ لِي أَمْرِي",
        meaning: "My Lord, expand my chest and make my task easy for me.",
        source: "Quran 20:25-26", daily: false),
    Dua(category: "Thankful", title: "Help me thank You",
        arabic: "اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ وَشُكْرِكَ وَحُسْنِ عِبَادَتِكَ",
        meaning: "O Allah, help me to remember You, to thank You, and to worship You well.",
        source: "Abu Dawud 1522", daily: true),
    Dua(category: "Thankful", title: "Thank You and act in a way that pleases You",
        arabic: "رَبِّ أَوْزِعْنِي أَنْ أَشْكُرَ نِعْمَتَكَ الَّتِي أَنْعَمْتَ عَلَيَّ وَعَلَىٰ وَالِدَيَّ وَأَنْ أَعْمَلَ صَالِحًا تَرْضَاهُ",
        meaning: "My Lord, enable me to be thankful for Your favour upon me and my parents, and to do righteous deeds that please You.",
        source: "Quran 27:19", daily: true),
    Dua(category: "Patience and blockers", title: "Pour patience upon us",
        arabic: "رَبَّنَا أَفْرِغْ عَلَيْنَا صَبْرًا وَثَبِّتْ أَقْدَامَنَا",
        meaning: "Our Lord, pour patience upon us and make our steps firm.",
        source: "Quran 2:250", daily: true),
    Dua(category: "Patience and blockers", title: "When something goes wrong",
        arabic: "إِنَّا لِلَّهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ، اللَّهُمَّ أْجُرْنِي فِي مُصِيبَتِي وَأَخْلِفْ لِي خَيْرًا مِنْهَا",
        meaning: "We belong to Allah and to Him we return. O Allah, reward me in my affliction and replace it with something better.",
        source: "Sahih Muslim 918", daily: false),
    Dua(category: "Patience and blockers", title: "Allah is enough for us",
        arabic: "حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ",
        meaning: "Allah is sufficient for us, and the best disposer of affairs.",
        source: "Quran 3:173", daily: false),
    Dua(category: "Simple provision", title: "Enough with the halal",
        arabic: "اللَّهُمَّ اكْفِنِي بِحَلَالِكَ عَنْ حَرَامِكَ وَأَغْنِنِي بِفَضْلِكَ عَمَّنْ سِوَاكَ",
        meaning: "O Allah, suffice me with what You made lawful so that I do not need what is unlawful, and make me independent of all others by Your grace.",
        source: "Tirmidhi 3563", daily: true),
    Dua(category: "Good people", title: "Good company (my own words)",
        arabic: "اللَّهُمَّ ارْزُقْنِي صُحْبَةَ الصَّالِحِينَ",
        meaning: "Ya Allah, grant me the company of righteous people, and make me a good friend to them.",
        source: "Personal dua (not a hadith text)", daily: false)
]

// MARK: Hadith and Quran
struct Hadith: Identifiable {
    let id = UUID()
    let topic: String
    let text: String
    let source: String
}

let hadiths: [Hadith] = [
    Hadith(topic: "Intention", text: "Actions are judged by intentions, and each person gets what they intended.", source: "Sahih al-Bukhari 1, Sahih Muslim 1907"),
    Hadith(topic: "Simple living", text: "Wealth is not having many possessions. True wealth is richness of the soul.", source: "Sahih al-Bukhari 6446, Sahih Muslim 1051"),
    Hadith(topic: "Basic needs", text: "The son of Adam has no better right than these: a house to live in, a garment to cover himself, and a piece of bread and water.", source: "Tirmidhi 2341"),
    Hadith(topic: "Basic needs", text: "Whoever wakes up safe in his body, secure in his home, with food for the day, it is as if the whole world was gathered for him.", source: "Tirmidhi 2346"),
    Hadith(topic: "Eating", text: "The son of Adam fills no vessel worse than his stomach. A few bites to keep him upright are enough. If he must fill it, one third for food, one third for drink, one third for breath.", source: "Tirmidhi 2380"),
    Hadith(topic: "Traveller", text: "Be in this world as if you were a stranger or a traveller.", source: "Sahih al-Bukhari 6416"),
    Hadith(topic: "Serving at home", text: "Aisha was asked what the Prophet did at home. She said he was in the service of his family, and when prayer time came he went out to pray.", source: "Sahih al-Bukhari 676"),
    Hadith(topic: "Health", text: "Your body has a right over you.", source: "Sahih al-Bukhari 1968"),
    Hadith(topic: "Learning", text: "Whoever follows a path seeking knowledge, Allah makes easy for him a path to Paradise.", source: "Sahih Muslim 2699"),
    Hadith(topic: "Understanding", text: "When Allah wants good for someone, He gives him understanding of the religion.", source: "Sahih al-Bukhari 71"),
    Hadith(topic: "Apply consistently", text: "The most beloved deeds to Allah are the most consistent, even if small.", source: "Sahih al-Bukhari 6464, Sahih Muslim 783"),
    Hadith(topic: "Good company", text: "A person is on the way of his close friend, so let each of you look at whom he befriends.", source: "Abu Dawud 4833, Tirmidhi 2378"),
    Hadith(topic: "Prioritise", text: "Strive for what benefits you, seek help from Allah and do not give up. If something befalls you, do not say 'if only', but say 'Allah decreed and what He willed He did'.", source: "Sahih Muslim 2664"),
    Hadith(topic: "Plan and trust", text: "A man asked whether to tie his camel or trust in Allah. The Prophet said: tie it, and then trust in Allah.", source: "Tirmidhi 2517"),
    Hadith(topic: "Patience", text: "How wonderful is the affair of the believer. If good comes he is thankful, and if hardship comes he is patient. Both are good for him.", source: "Sahih Muslim 2999"),
    Hadith(topic: "Patience", text: "Patience is at the first strike of the calamity.", source: "Sahih al-Bukhari 1283"),
    Hadith(topic: "Flexibility", text: "Make things easy and do not make them difficult.", source: "Sahih al-Bukhari 69, Sahih Muslim 1734"),
    Hadith(topic: "Reflection", text: "O you who believe, fear Allah, and let every soul look at what it has put forth for tomorrow.", source: "Quran 59:18"),
    Hadith(topic: "Thankfulness", text: "If you are grateful, I will surely increase you.", source: "Quran 14:7"),
    Hadith(topic: "Being pleased", text: "Allah is pleased with them and they are pleased with Him.", source: "Quran 98:8"),
    Hadith(topic: "Mercy", text: "Do not despair of the mercy of Allah. Indeed Allah forgives all sins.", source: "Quran 39:53")
]

// MARK: Quests (apply!)
struct Quest: Identifiable {
    let id: String
    let area: String
    let title: String
    let detail: String
    let coins: Int
    let xp: Int
}

let questAreas: [(String, String)] = [
    ("Food", "fork.knife"), ("Clothes", "tshirt"), ("Shelter", "house"),
    ("Transport", "figure.walk"), ("Health", "heart.text.square"), ("Learning", "book"),
    ("People", "person.2"), ("Thankful", "hands.sparkles"), ("Patience", "hourglass"),
    ("Simple life", "leaf")
]

let quests: [Quest] = [
    Quest(id: "f1", area: "Food", title: "Cook one simple meal at home", detail: "Rice, dal or eggs with a vegetable. Basic is enough.", coins: 8, xp: 15),
    Quest(id: "f2", area: "Food", title: "Eat simply, stop before full", detail: "One plain meal, no extras.", coins: 5, xp: 10),
    Quest(id: "f3", area: "Food", title: "Learn one new basic recipe", detail: "Watch it, then cook it.", coins: 10, xp: 20),
    Quest(id: "f4", area: "Food", title: "Plan tomorrow's meals (5 min)", detail: "Decide, shop once, waste less.", coins: 5, xp: 10),
    Quest(id: "c1", area: "Clothes", title: "Wash, mend or organise clothes", detail: "Keep a few clean, durable sets.", coins: 6, xp: 12),
    Quest(id: "c2", area: "Clothes", title: "Give away one unused item", detail: "Own less, share more.", coins: 8, xp: 15),
    Quest(id: "s1", area: "Shelter", title: "Tidy and clean your space for 10 minutes", detail: "A clean simple home is enough.", coins: 6, xp: 12),
    Quest(id: "s2", area: "Shelter", title: "Fix one small thing at home", detail: "Tap, switch, door, shelf. Learn by doing.", coins: 10, xp: 20),
    Quest(id: "t1", area: "Transport", title: "Walk or cycle instead of riding", detail: "One short trip is enough.", coins: 6, xp: 12),
    Quest(id: "t2", area: "Transport", title: "Learn a transport basic", detail: "Bus or train route, tyre check, vehicle papers.", coins: 8, xp: 15),
    Quest(id: "h1", area: "Health", title: "Walk 30 minutes", detail: "Your body has a right over you.", coins: 8, xp: 15),
    Quest(id: "h2", area: "Health", title: "Drink water, sleep on time", detail: "Simple basics keep you ready.", coins: 5, xp: 10),
    Quest(id: "h3", area: "Health", title: "Stretch or exercise 10 minutes", detail: "Small and daily.", coins: 6, xp: 12),
    Quest(id: "h4", area: "Health", title: "Learn one first aid basic", detail: "Cuts, burns, fever, choking.", coins: 10, xp: 20),
    Quest(id: "l1", area: "Learning", title: "Read for 20 minutes", detail: "Protect your reading time.", coins: 8, xp: 15),
    Quest(id: "l2", area: "Learning", title: "Watch or listen to one lesson", detail: "Then apply one thing from it.", coins: 8, xp: 15),
    Quest(id: "l3", area: "Learning", title: "Write 3 lines from what you learned", detail: "Understand it in your own words.", coins: 6, xp: 12),
    Quest(id: "p1", area: "People", title: "Spend time with a good person", detail: "Someone who lifts you toward good.", coins: 10, xp: 20),
    Quest(id: "p2", area: "People", title: "Call a parent or relative", detail: "Keep the ties.", coins: 8, xp: 15),
    Quest(id: "p3", area: "People", title: "Help one person today", detail: "Small help counts.", coins: 8, xp: 15),
    Quest(id: "p4", area: "People", title: "Limit one time-wasting chat or group", detail: "Politely step back.", coins: 8, xp: 15),
    Quest(id: "g1", area: "Thankful", title: "Write 3 things you are thankful for", detail: "Then say Alhamdulillah.", coins: 5, xp: 10),
    Quest(id: "g2", area: "Thankful", title: "Thank one person directly", detail: "Say it out loud.", coins: 6, xp: 12),
    Quest(id: "b1", area: "Patience", title: "Pause 10 seconds before reacting", detail: "Make a short dua, then respond.", coins: 6, xp: 12),
    Quest(id: "b2", area: "Patience", title: "Take one step on a blocked task", detail: "Find another way, however small.", coins: 10, xp: 20),
    Quest(id: "m1", area: "Simple life", title: "Skip one purchase you do not need", detail: "Needs first, wants later.", coins: 8, xp: 15),
    Quest(id: "m2", area: "Simple life", title: "Declutter one drawer or shelf", detail: "Less to manage, more peace.", coins: 6, xp: 12),
    Quest(id: "m3", area: "Simple life", title: "Spend one hour offline", detail: "Phone away. Use it for something real.", coins: 8, xp: 15),
    Quest(id: "m4", area: "Simple life", title: "Pray salah on time with focus", detail: "Anchor your day around it.", coins: 10, xp: 20)
]

// MARK: Learning curriculum
struct Topic: Identifiable {
    let id = UUID()
    let title: String
    let area: String
    let summary: String
    let hadith: String
    let steps: [String]
    let query: String
}

let curriculum: [Topic] = [
    Topic(title: "Live simply and be content", area: "Simple life",
          summary: "Need little, want less. Separate needs (food, clothes, shelter, transport, health) from wants.",
          hadith: "True wealth is richness of the soul. (Bukhari 6446)",
          steps: ["List your real needs on one page", "Skip one want this week", "Say Alhamdulillah for what you already have"],
          query: "simple living basics minimalism"),
    Topic(title: "Basic cooking", area: "Food",
          summary: "Learn 5 simple meals: rice, lentils, eggs, one vegetable dish, roti or bread. Do not depend on outside food.",
          hadith: "The Prophet served his family at home. (Bukhari 676)",
          steps: ["Cook the same simple meal 3 times this week", "Learn rice plus one protein", "Plan a 3 day menu and shop once"],
          query: "basic cooking for beginners simple meals"),
    Topic(title: "Basic clothes", area: "Clothes",
          summary: "A few clean, modest, durable sets are enough. Learn washing, drying and simple mending.",
          hadith: "A garment to cover oneself is among the basic rights. (Tirmidhi 2341)",
          steps: ["Count what you actually wear", "Learn to sew a button", "Give away what you have not worn in a year"],
          query: "basic wardrobe how to sew a button"),
    Topic(title: "Basic shelter", area: "Shelter",
          summary: "A clean, safe, simple home is enough. Keep it tidy and fix small things early.",
          hadith: "Safe in body, secure in home, food for the day: the world is gathered. (Tirmidhi 2346)",
          steps: ["Clean one area 10 minutes daily", "Learn to fix one household thing", "Check safety: locks, wiring, fire"],
          query: "basic home maintenance for beginners"),
    Topic(title: "Basic transport", area: "Transport",
          summary: "Know cheap, simple ways to move: walk, cycle, bus, train. A vehicle is a tool, not a status.",
          hadith: "Be in this world like a traveller. (Bukhari 6416)",
          steps: ["Walk or cycle one short trip", "Learn local bus or train routes", "Learn basic vehicle care"],
          query: "basic bike and car maintenance for beginners"),
    Topic(title: "Look after your health", area: "Health",
          summary: "Sleep, walk, drink water, eat simply. Be ready in body for what comes.",
          hadith: "Your body has a right over you. (Bukhari 1968)",
          steps: ["Fix a sleep and wake time", "Walk 30 minutes daily", "Learn basic first aid"],
          query: "basic first aid and healthy habits"),
    Topic(title: "Time for reading and learning", area: "Learning",
          summary: "Fix a daily slot for reading and learning. Small and consistent beats big and rare.",
          hadith: "A path of knowledge is made easy to Paradise. (Muslim 2699)",
          steps: ["Pick one daily 20 minute slot", "Keep one book or course at a time", "Write 3 lines after each session"],
          query: "how to build a daily reading habit"),
    Topic(title: "Choose good company", area: "People",
          summary: "You become like those you spend time with. Find good people and give them your time.",
          hadith: "A person is on the way of his close friend. (Abu Dawud 4833)",
          steps: ["List who lifts you toward good", "Meet one of them this week", "Reduce time with what wastes yours"],
          query: "how to choose good friends"),
    Topic(title: "Be thankful", area: "Thankful",
          summary: "Notice what you have. Thank Allah, thank people, and use blessings for good.",
          hadith: "If you are grateful, I will surely increase you. (Quran 14:7)",
          steps: ["Write 3 thanks daily", "Thank one person directly", "Use one blessing to help someone"],
          query: "gratitude practice daily"),
    Topic(title: "Patience (sabr)", area: "Patience",
          summary: "Hold steady when things are slow or hard. Patience is a skill you train.",
          hadith: "Both ease and hardship are good for the believer. (Muslim 2999)",
          steps: ["Wait 10 seconds before reacting", "Say Inna lillahi in hardship", "Write what you can and cannot control"],
          query: "patience sabr in Islam"),
    Topic(title: "Blocked? Be flexible", area: "Patience",
          summary: "Accept the block. Keep the goal, change the method. List three other ways and try the easiest.",
          hadith: "Make things easy and do not make them difficult. (Bukhari 69)",
          steps: ["Accept that this way is blocked", "List 3 other ways", "Take one small step on the easiest"],
          query: "how to adapt when plans fail"),
    Topic(title: "Prioritise, delegate, drop", area: "Simple life",
          summary: "Do yourself only what needs you. Plan what is important. Delegate what is urgent but small. Drop the rest.",
          hadith: "Strive for what benefits you. (Muslim 2664)",
          steps: ["Sort tasks by important and urgent", "Delegate one thing", "Drop one thing for good"],
          query: "Eisenhower matrix explained"),
    Topic(title: "Plan, then trust Allah", area: "Simple life",
          summary: "Make the plan and take the means. Then rely on Allah for the result.",
          hadith: "Tie your camel, then trust in Allah. (Tirmidhi 2517)",
          steps: ["Write a plan for one goal", "Take the first step today", "Make dua and leave the result to Allah"],
          query: "how to make a simple plan"),
    Topic(title: "Reflect and adjust", area: "Simple life",
          summary: "Reflect daily, weekly, monthly, quarterly and yearly. Keep what works, remove what does not, add one new thing.",
          hadith: "Let every soul look at what it has sent forward for tomorrow. (Quran 59:18)",
          steps: ["Reflect 2 minutes every night", "Weekly: keep, add, remove", "Monthly and yearly: set direction"],
          query: "weekly review habit")
]

let nudgeNotifications = [
    "Apply one small thing today: cook, walk, read, or help someone.",
    "Ask Allah to be pleased with you. Then act.",
    "Learning is good. Applying is better. Do one thing now.",
    "Blocked? Accept it, then find another way.",
    "Is something not working? Remove it. Add one small thing that does.",
    "Spend time with a good person today.",
    "Be thankful. Keep it simple. Keep it steady."
]
