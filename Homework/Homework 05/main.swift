import Playgrounds

// MARK: - ტიპები

enum Genre: String {
    case pop
    case rock
    case jazz
    case classical

    func label() -> String {
        rawValue.uppercased()
    }

    func recommendedVolume() -> Int {
        switch self {
        case .pop:
            return 60
        case .rock:
            return 80
        case .jazz:
            return 40
        case .classical:
            return 30
        }
    }

    func isGoodForStudying() -> Bool {
        switch self {
        case .jazz, .classical:
            return true
        case .pop, .rock:
            return false
        }
    }

    mutating func next() {
        switch self {
        case .pop:
            self = .rock
        case .rock:
            self = .jazz
        case .jazz:
            self = .classical
        case .classical:
            self = .pop
        }
    }
}

struct AppConfig {
    static let appName = "GeoBeats"
    static let version = "1.0"
    static let maxVolume = 100

    static func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60

        if remainingSeconds < 10 {
            return "\(minutes):0\(remainingSeconds)"
        }

        return "\(minutes):\(remainingSeconds)"
    }

    static func welcomeMessage(for name: String? = nil) -> String {
        if let name = name {
            return "Welcome to \(AppConfig.appName), \(name)!"
        }

        return "Welcome to \(AppConfig.appName)!"
    }
}

struct Song {
    var title: String
    var artist: String
    var genre: Genre
    var durationInSeconds: Int
    var plays: Int = 0

    var formattedDuration: String {
        AppConfig.formatTime(durationInSeconds)
    }

    var durationInMinutes: Double {
        get {
            Double(durationInSeconds) / 60
        }
        set {
            durationInSeconds = Int((newValue * 60).rounded())
        }
    }

    mutating func play(times: Int = 1) {
        plays += times
    }

    mutating func resetPlays() {
        plays = 0
    }
}

class PartyQueue {
    var name: String
    var songs: [Song]

    init(name: String, songs: [Song]) {
        self.name = name
        self.songs = songs
    }
}

class Player {
    var volume: Int = 50 {
        didSet {
            if volume > AppConfig.maxVolume {
                volume = AppConfig.maxVolume
            } else if volume < 0 {
                volume = 0
            }

            print("Volume: \(oldValue) -> \(volume)")
        }
    }

    var currentSong: Song? {
        willSet {
            if let newSong = newValue {
                print("Up next: \(newSong.title)")
            }
        }
        didSet {
            if let oldSong = oldValue {
                print("Finished: \(oldSong.title)")
                history.append(oldSong.title)
            }
        }
    }

    var history: [String] = []

    lazy var equalizerPresets: [String] = loadPresets()

    func loadPresets() -> [String] {
        print("Loading equalizer presets...")
        return ["Flat", "Bass Boost", "Vocal", "Night"]
    }
}

class MediaItem {
    var title: String
    var durationInSeconds: Int

    init(title: String, durationInSeconds: Int = 0) {
        self.title = title
        self.durationInSeconds = durationInSeconds
    }

    func typeName() -> String {
        "Media"
    }

    func describe() -> String {
        "\(typeName()): \(title), \(formattedDuration())"
    }

    final func formattedDuration() -> String {
        AppConfig.formatTime(durationInSeconds)
    }
}

class Track: MediaItem {
    var artist: String?
    var genre: Genre = .pop

    override func typeName() -> String {
        "Track"
    }

    override func describe() -> String {
        let artistName = artist ?? "Unknown artist"
        return "\(typeName()): \(title) by \(artistName) [\(genre.label())], \(formattedDuration())"
    }
}

class Podcast: MediaItem {
    var host: String?
    var episode: Int = 1

    override func typeName() -> String {
        "Podcast"
    }

    override func describe() -> String {
        let hostName = host ?? "Unknown host"
        return "\(typeName()): \(title) #\(episode), host: \(hostName), \(formattedDuration())"
    }
}

class Audiobook: MediaItem {
    override func typeName() -> String {
        "Audiobook"
    }
}

class Playlist {
    static let maxItems = 5

    let name: String
    var owner: String?

    var items: [MediaItem] {
        didSet {
            print("\(name): \(oldValue.count) -> \(items.count) items")
        }
    }

    init(name: String, owner: String? = nil, items: [MediaItem] = []) {
        self.name = name
        self.owner = owner
        self.items = items
    }

    var totalDuration: Int {
        items.reduce(0) { $0 + $1.durationInSeconds }
    }

    var summary: String {
        let ownerName = owner ?? AppConfig.appName
        return "\(name) by \(ownerName), \(items.count) items, \(AppConfig.formatTime(totalDuration))"
    }

    func add(_ item: MediaItem) {
        if items.count >= Playlist.maxItems {
            print("\(name) is full, \(item.title) was not added")
        } else {
            items.append(item)
        }
    }

    func remove(at index: Int) {
        if index >= 0 && index < items.count {
            items.remove(at: index)
        } else {
            print("No item at index \(index)")
        }
    }

    func printReport() {
        print("=== \(summary) ===")

        for (index, item) in items.enumerated() {
            print("\(index + 1). \(item.describe())")
        }

        print("Titles: \(items.map { $0.title }.joined(separator: " | "))")
    }
}

class PremiumPlaylist: Playlist {
    override func add(_ item: MediaItem) {
        items.append(item)
    }
}

// MARK: - დავალება 1: სიმღერების ბიბლიოთეკა
#Playground("Task 1") {
    let songs: [Song] = [
        Song(title: "Blinding Lights", artist: "The Weeknd", genre: .pop, durationInSeconds: 204),
        Song(title: "Bohemian Rhapsody", artist: "Queen", genre: .rock, durationInSeconds: 354),
        Song(title: "Take Five", artist: "Dave Brubeck", genre: .jazz, durationInSeconds: 324),
        Song(title: "Levitating", artist: "Dua Lipa", genre: .pop, durationInSeconds: 186)
    ]

    var total = 0
    var longest = songs[0]

    for song in songs {
        print("\(song.title) by \(song.artist), \(song.durationInSeconds) sec")

        total += song.durationInSeconds

        if song.durationInSeconds > longest.durationInSeconds {
            longest = song
        }
    }

    print("Songs: \(songs.count), total: \(total) sec")
    print("Longest: \(longest.title)")
}

// MARK: - დავალება 2: ასლი თუ იგივე ობიექტი?
#Playground("Task 2") {
    let original = Song(title: "Blinding Lights", artist: "The Weeknd", genre: .pop, durationInSeconds: 204)
    var copy = original
    copy.title = "Blinding Lights (Remix)"

    print("Original: \(original.title)")
    print("Copy: \(copy.title)")

    let takeFive = Song(title: "Take Five", artist: "Dave Brubeck", genre: .jazz, durationInSeconds: 324)

    let myQueue = PartyQueue(name: "Friday", songs: [original])
    let friendsQueue = myQueue

    friendsQueue.name = "Friday Party"
    friendsQueue.songs.append(takeFive)

    print("My queue: \(myQueue.name), \(myQueue.songs.count) songs")
    print("Friend's queue: \(friendsQueue.name), \(friendsQueue.songs.count) songs")
}

// MARK: - დავალება 3: ჟანრის მეთოდები
#Playground("Task 3") {
    let songs: [Song] = [
        Song(title: "Blinding Lights", artist: "The Weeknd", genre: .pop, durationInSeconds: 204),
        Song(title: "Bohemian Rhapsody", artist: "Queen", genre: .rock, durationInSeconds: 354),
        Song(title: "Take Five", artist: "Dave Brubeck", genre: .jazz, durationInSeconds: 324),
        Song(title: "Clair de Lune", artist: "Claude Debussy", genre: .classical, durationInSeconds: 300)
    ]

    var goodForStudying = 0

    for song in songs {
        print("\(song.title) [\(song.genre.label())] volume: \(song.genre.recommendedVolume())")

        if song.genre.isGoodForStudying() {
            goodForStudying += 1
        }
    }

    print("Good for studying: \(goodForStudying) of \(songs.count)")
}

// MARK: - დავალება 4: გამოთვლადი თვისებები
#Playground("Task 4") {
    var levitating = Song(title: "Levitating", artist: "Dua Lipa", genre: .pop, durationInSeconds: 186)

    print("Levitating: \(levitating.formattedDuration)")
    print("Minutes: \(levitating.durationInMinutes)")
    print("Wrong minutes: \(Double(levitating.durationInSeconds / 60))")

    levitating.durationInMinutes = 4.5
    print("New duration: \(levitating.durationInSeconds) sec, \(levitating.formattedDuration)")

    let intro = Song(title: "Intro", artist: "The xx", genre: .rock, durationInSeconds: 128)
    print("Intro: \(intro.formattedDuration)")
}

// MARK: - დავალება 5: mutating
#Playground("Task 5") {
    var levitating = Song(title: "Levitating", artist: "Dua Lipa", genre: .pop, durationInSeconds: 186)

    levitating.play()
    levitating.play(times: 3)
    print("Levitating plays: \(levitating.plays)")

    var copy = levitating
    copy.play(times: 10)
    print("Song: \(levitating.plays), copy: \(copy.plays)")

    copy.resetPlays()
    print("Copy after reset: \(copy.plays)")

    var genre = Genre.pop
    var path = genre.label()

    for _ in 1...4 {
        genre.next()
        path += " -> \(genre.label())"
    }

    print("Genres: \(path)")
}

// MARK: - დავალება 6: static
#Playground("Task 6") {
    print("\(AppConfig.appName) v\(AppConfig.version)")
    print(AppConfig.welcomeMessage(for: "Nini"))
    print(AppConfig.welcomeMessage())

    let times = [204, 65, 9, 3600]

    for time in times {
        print("\(time) sec = \(AppConfig.formatTime(time))")
    }

    print("Max volume: \(AppConfig.maxVolume)")

    // პასუხი: formatTime არც ერთი ობიექტის მონაცემს არ იყენებს, ის მხოლოდ მიღებულ წამებს გარდაქმნის, ამიტომ ეკუთვნის ტიპს და არა ობიექტს.
    // static რომ არ ყოფილიყო, ჯერ AppConfig-ის ობიექტი უნდა შეგვექმნა (let config = AppConfig()) და config.formatTime(204) გამოგვეძახა.
    // ახლა კი პირდაპირ AppConfig.formatTime(204) გვყოფნის, Song-იც ობიექტის გარეშე იყენებს მას.
}

// MARK: - დავალება 7: Player: დამკვირვებლები და lazy
#Playground("Task 7") {
    let blindingLights = Song(title: "Blinding Lights", artist: "The Weeknd", genre: .pop, durationInSeconds: 204)
    let takeFive = Song(title: "Take Five", artist: "Dave Brubeck", genre: .jazz, durationInSeconds: 324)

    let player = Player()

    player.volume = 70
    player.volume = 150
    player.volume = -20

    player.currentSong = blindingLights
    player.currentSong = takeFive
    player.currentSong = nil

    print("History: \(player.history.joined(separator: ", "))")

    print("Opening settings")
    print("Presets: \(player.equalizerPresets.count)")
    print("Presets: \(player.equalizerPresets.joined(separator: ", "))")

    // პასუხი: equalizerPresets არის lazy, ამიტომ loadPresets() სრულდება მხოლოდ პირველ მიმართვაზე და არა Player-ის შექმნისას.
    // ამიტომ Loading equalizer presets... Opening settings-ის შემდეგ ისაბეჭდება. მიღებული მასივი ინახება და მეორე მიმართვაზე ხელახლა აღარ იტვირთება.
}

// MARK: - დავალება 8: მემკვიდრეობა
#Playground("Task 8") {
    let bohemianRhapsody = Track(title: "Bohemian Rhapsody", durationInSeconds: 354)
    bohemianRhapsody.artist = "Queen"
    bohemianRhapsody.genre = .rock

    let swiftTalk = Podcast(title: "Swift Talk", durationInSeconds: 2700)
    swiftTalk.host = "Nika"
    swiftTalk.episode = 12

    let littlePrince = Audiobook(title: "The Little Prince", durationInSeconds: 6300)

    let demo = Track(title: "Untitled Demo")

    print(bohemianRhapsody.describe())
    print(swiftTalk.describe())
    print(littlePrince.describe())
    print(demo.describe())

    // override func formattedDuration() -> String { "" }
    // Xcode-ის შეცდომა: Instance method overrides a 'final' instance method.
    // final მეთოდის გადაფარვა შეუძლებელია, ამიტომ ეს კოდი არ დაკომპილირდებოდა.

    // პასუხი: Audiobook-ს describe() არ აქვს გადაფარებული, ამიტომ სრულდება MediaItem-ის describe(), რომელიც typeName()-ს იძახებს.
    // typeName() კი ობიექტის რეალური კლასის მიხედვით შეირჩევა და Audiobook-ში ის გადაფარებულია, ამიტომ იბეჭდება Audiobook: და არა Media:.
}

// MARK: - დავალება 9: ერთი ბიბლიოთეკა ყველა ტიპისთვის
#Playground("Task 9") {
    let blindingLights = Track(title: "Blinding Lights", durationInSeconds: 204)
    blindingLights.artist = "The Weeknd"

    let swiftTalk = Podcast(title: "Swift Talk", durationInSeconds: 2700)
    swiftTalk.host = "Nika"
    swiftTalk.episode = 12

    let takeFive = Track(title: "Take Five", durationInSeconds: 324)
    takeFive.artist = "Dave Brubeck"
    takeFive.genre = .jazz

    let littlePrince = Audiobook(title: "The Little Prince", durationInSeconds: 6300)

    let library: [MediaItem] = [blindingLights, swiftTalk, takeFive, littlePrince]

    for (index, item) in library.enumerated() {
        print("\(index + 1). \(item.describe())")
    }

    print("Titles: \(library.map { $0.title }.joined(separator: " | "))")
    print("Durations: \(library.map { $0.formattedDuration() }.joined(separator: ", "))")

    let total = library.reduce(0) { $0 + $1.durationInSeconds }
    print("Total: \(AppConfig.formatTime(total))")

    let tracks = library.reduce(0) { count, item in
        item.typeName() == "Track" ? count + 1 : count
    }
    print("Tracks: \(tracks) of \(library.count)")

    // პასუხი: Track, Podcast და Audiobook MediaItem-ის შვილი კლასებია, ამიტომ თითოეული მათგანი MediaItem-ადაც ითვლება და [MediaItem] მასივში ჩაეტევა.
    // item.describe()-ის გამოძახებისას Swift ობიექტის რეალურ ტიპს ამოწმებს (პოლიმორფიზმი), ამიტომ ყოველი შვილი კლასის გადაფარებული ვერსია სრულდება.
}

// MARK: - დავალება 10: ფლეილისტი
#Playground("Task 10") {
    let blindingLights = Track(title: "Blinding Lights", durationInSeconds: 204)
    blindingLights.artist = "The Weeknd"

    let takeFive = Track(title: "Take Five", durationInSeconds: 324)
    takeFive.artist = "Dave Brubeck"
    takeFive.genre = .jazz

    let swiftTalk = Podcast(title: "Swift Talk", durationInSeconds: 2700)
    swiftTalk.host = "Nika"
    swiftTalk.episode = 12

    let bohemianRhapsody = Track(title: "Bohemian Rhapsody", durationInSeconds: 354)
    bohemianRhapsody.artist = "Queen"
    bohemianRhapsody.genre = .rock

    let chill = Playlist(name: "Chill")
    print(chill.summary)

    let starter = Playlist(name: "Starter", items: [blindingLights, bohemianRhapsody])
    print(starter.summary)

    let roadTrip = Playlist(name: "Road Trip", owner: "Nini")
    let sharedWithFriend = roadTrip

    roadTrip.add(blindingLights)
    sharedWithFriend.add(swiftTalk)
    roadTrip.add(bohemianRhapsody)
    sharedWithFriend.add(takeFive)
    roadTrip.add(blindingLights)
    roadTrip.add(bohemianRhapsody)

    roadTrip.remove(at: 1)
    roadTrip.remove(at: 10)

    roadTrip.printReport()

    // პასუხი 1: init-ში items-ს მნიშვნელობა ობიექტის შექმნისას ენიჭება, didSet კი მხოლოდ უკვე შექმნილ ობიექტზე მუშაობს, ამიტომ Starter: 0 -> 2 items არ იბეჭდება.
    // პასუხი 2: Playlist class-ია (reference ტიპი), ამიტომ roadTrip და sharedWithFriend ერთსა და იმავე ობიექტზე მიუთითებს და Swift Talk ორივეში ჩანს.
    // Playlist struct რომ ყოფილიყო, sharedWithFriend ცალკე ასლი იქნებოდა და მასში დამატებული ელემენტები roadTrip-ში არ გამოჩნდებოდა.
}

// MARK: - ბონუს დავალება
#Playground("Bonus Task") {
    let premium = PremiumPlaylist(name: "Everything", owner: "Ani")

    for number in 1...6 {
        let song = Track(title: "Song \(number)", durationInSeconds: 60)
        premium.add(song)
    }

    let all: [Playlist] = [Playlist(name: "Free"), premium]

    for playlist in all {
        print(playlist.summary)
    }
}
