import Playgrounds

// MARK: - დავალება 1: ფასის გამოთვლა
#Playground("Task 1") {
    let fare = { (distance: Double) -> Double in return 3.0 + distance * 1.5 }

    let distances: [Double] = [4.0, 10.0]

    for distance in distances {
        print("\(distance) km: \(fare(distance)) ₾")
    }

    let addTip = { (price: Double, tip: Double) -> Double in return price + tip }
    let addTipShort: (Double, Double) -> Double = { price, tip in price + tip }
    let addTipShortest: (Double, Double) -> Double = { $0 + $1 }

    let price = 18.0
    let tip = 2.0

    print("Full: \(addTip(price, tip)) ₾")
    print("Short: \(addTipShort(price, tip)) ₾")
    print("Shortest: \(addTipShortest(price, tip)) ₾")
}

// MARK: - დავალება 2: ტარიფები
#Playground("Task 2") {
    let basePrice = 20.0

    func calculatePrice(_ base: Double, rule: (Double) -> Double) -> Double {
        rule(base)
    }

    let nightPrice = calculatePrice(basePrice, rule: { $0 * 1.5 })
    let promoPrice = calculatePrice(basePrice) { $0 - 4.0 }
    let rainPrice = calculatePrice(basePrice) { $0 + 2.5 }

    print("Night: \(nightPrice) ₾")
    print("Promo: \(promoPrice) ₾")
    print("Rain: \(rainPrice) ₾")
}

// MARK: - დავალება 3: მგზავრობების ისტორია
#Playground("Task 3") {
    let tripPrices: [Double] = [6.5, 14.0, 9.0, 27.5, 4.0, 18.0]

    let expensive = tripPrices.filter { $0 > 10.0 }
    print("Expensive: \(expensive)")

    var expensiveFromLoop: [Double] = []

    for price in tripPrices {
        if price > 10.0 {
            expensiveFromLoop.append(price)
        }
    }

    print("Expensive (for-in): \(expensiveFromLoop)")

    let cheap = tripPrices.filter { $0 <= 6.5 }
    print("Cheap: \(cheap)")
    print("Cheap trips: \(cheap.count)")

    func pickPrice(_ prices: [Double], compare: (Double, Double) -> Bool) -> Double {
        var picked = prices.first ?? 0.0

        for price in prices {
            if compare(price, picked) {
                picked = price
            }
        }

        return picked
    }

    let mostExpensive = pickPrice(tripPrices) { $0 > $1 }
    let cheapest = pickPrice(tripPrices) { $0 < $1 }

    print("Most expensive: \(mostExpensive) ₾")
    print("Cheapest: \(cheapest) ₾")

    // პასუხი: filter-ის closure აბრუნებს Bool-ს: თუ true-ა, ელემენტი ახალ მასივში რჩება.
    // $0 არის closure-ის პირველი პარამეტრი, ანუ მასივის მიმდინარე ელემენტი.
}

// MARK: - დავალება 4: მანქანის გამოძახება
#Playground("Task 4") {
    let balance = 30.0

    func bookRide(balance: Double, price: Double, completion: @escaping (Bool, String) -> Void) {
        if price <= 0 {
            completion(false, "Invalid price")
        } else if price > balance {
            completion(false, "Not enough money")
        } else {
            completion(true, "Ride booked. Left: \(balance - price) ₾")
        }
    }

    let ridePrices: [Double] = [12.0, 45.0, 0.0]

    for price in ridePrices {
        bookRide(balance: balance, price: price) { isBooked, message in
            print("\(isBooked ? "✅" : "❌") \(message)")
        }
    }

    // პასუხი: return მნიშვნელობას მაშინვე აბრუნებს და ფუნქცია სრულდება.
    // completion არის გადაცემული closure, რომელსაც ფუნქცია შედეგით იძახებს. მისი გამოძახება მოგვიანებითაც შეიძლება
    // (მაგალითად, სერვერის პასუხის შემდეგ).
}

// MARK: - დავალება 5: მანქანის კლასი
#Playground("Task 5") {
    enum CarType: String {
        case economy = "Economy"
        case comfort = "Comfort"
        case business = "Business"
    }

    func pricePerKm(for type: CarType) -> Double {
        switch type {
        case .economy:
            return 1.0
        case .comfort:
            return 1.5
        case .business:
            return 2.5
        }
    }

    let distance = 8.0
    let carTypes: [CarType] = [.economy, .comfort, .business]

    for type in carTypes {
        print("\(type.rawValue): \(distance * pricePerKm(for: type)) ₾")
    }

    let selected: CarType = .business

    if selected == .business {
        print("VIP ride selected")
    }

    let typeNames = ["Comfort", "Luxury"]

    for name in typeNames {
        if let type = CarType(rawValue: name) {
            print("Found: \(type.rawValue)")
        } else {
            print("Unknown car type: \(name)")
        }
    }

    // პასუხი: კოდი აღარ დაკომპილირდება ("Switch must be exhaustive"), რადგან default არ გვაქვს
    // და switch-მა ყველა case უნდა დაფაროს. ასე ახალი case-ის დავიწყება შეუძლებელია.
}

// MARK: - დავალება 6: შეკვეთის სტატუსი
#Playground("Task 6") {
    enum RideStatus {
        case searching, accepted, onTheWay, completed, cancelled
    }

    let statuses: [RideStatus] = [.searching, .accepted, .onTheWay, .completed, .cancelled]
    let history: [RideStatus] = [.completed, .cancelled, .completed, .completed]

    func message(for status: RideStatus) -> String {
        switch status {
        case .accepted:
            return "Driver accepted your ride"
        case .onTheWay:
            return "Driver is on the way"
        case .completed:
            return "Trip completed"
        case .cancelled:
            return "Ride cancelled"
        default:
            return "Please wait..."
        }
    }

    for status in statuses {
        print(message(for: status))
    }

    let completedRides = history.filter { $0 == .completed }
    print("Completed rides: \(completedRides.count)")
}

// MARK: - დავალება 7: მგზავრობა
#Playground("Task 7") {
    enum CarType: String {
        case economy = "Economy"
        case comfort = "Comfort"
        case business = "Business"
    }

    struct Trip {
        let from: String
        let to: String
        let distance: Double
        let carType: CarType

        func pricePerKm() -> Double {
            switch carType {
            case .economy:
                return 1.0
            case .comfort:
                return 1.5
            case .business:
                return 2.5
            }
        }

        func price() -> Double {
            3.0 + distance * pricePerKm()
        }
    }

    let trips: [Trip] = [
        Trip(from: "Vake", to: "Saburtalo", distance: 4.0, carType: .economy),
        Trip(from: "Station Square", to: "Airport", distance: 18.0, carType: .comfort),
        Trip(from: "Gldani", to: "Old Town", distance: 10.0, carType: .business)
    ]

    var total = 0.0

    for trip in trips {
        print("\(trip.from) → \(trip.to) (\(trip.carType.rawValue)): \(trip.price()) ₾")
        total += trip.price()
    }

    print("Total: \(total) ₾")

    let longTrips = trips.filter { $0.distance > 5.0 }
    print("Long trips: \(longTrips.count)")

    // პასუხი: struct-ს Swift ავტომატურად უქმნის memberwise init-ს, რომელიც ყველა ველს იღებს.
}

// MARK: - დავალება 8: შენახული მისამართი და საფულე
#Playground("Task 8") {
    struct SavedRoute {
        var to: String
    }

    class Wallet {
        var balance: Double

        init(balance: Double) {
            self.balance = balance
        }
    }

    let home = SavedRoute(to: "Vake")
    var work = home
    work.to = "Saburtalo"

    let myWallet = Wallet(balance: 50.0)
    let familyWallet = myWallet
    familyWallet.balance -= 20.0

    // ველოდები: home დარჩება "Vake", work გახდება "Saburtalo",
    // ხოლო myWallet-იც და familyWallet-იც 30.0 ₾ იქნება.
    print("Home: \(home.to)")
    print("Work: \(work.to)")
    print("My wallet: \(myWallet.balance) ₾")
    print("Family wallet: \(familyWallet.balance) ₾")

    // პასუხი: struct value ტიპია, ამიტომ work არის ასლი და მისი შეცვლა home-ს არ ეხება.
    // class reference ტიპია: myWallet და familyWallet ერთსა და იმავე ობიექტზე მიუთითებს.
    // let ნიშნავს, რომ familyWallet სხვა ობიექტზე ვერ გადავა, მაგრამ ობიექტის var ველი იცვლება.
}

// MARK: - დავალება 9: მძღოლები
#Playground("Task 9") {
    class Driver {
        let name: String
        let rating: Double
        var trips: Int

        init(name: String, rating: Double, trips: Int) {
            self.name = name
            self.rating = rating
            self.trips = trips
        }

        func info() {
            print("\(name) — ★\(rating), trips: \(trips)")
        }

        func completeTrip() {
            trips += 1
        }

        deinit {
            print("\(name) signed out")
        }
    }

    class PremiumDriver: Driver {
        func offerWater() {
            print("\(name) offers water")
        }
    }

    var driver: PremiumDriver? = PremiumDriver(name: "Giorgi", rating: 4.9, trips: 120)
    var sameDriver = driver

    driver?.info()
    sameDriver?.completeTrip()
    driver?.info()
    driver?.offerWater()

    driver = nil
    print("First reference removed")

    sameDriver = nil
    print("Shift ended")

    // პასუხი: driver = nil მხოლოდ ერთ მიმთითებელს შლის, ობიექტს კიდევ sameDriver ინახავს.
    // deinit მაშინ გამოიძახება, როცა ბოლო მიმთითებელიც წაიშლება (ARC).
    // PremiumDriver-ს info() და init აქვს, რადგან ისინი Driver-ისგან მემკვიდრეობით მიიღო.
}

// MARK: - დავალება 10: საბოლოო ჩეკი
#Playground("Task 10") {
    enum CarType: String {
        case economy = "Economy"
        case comfort = "Comfort"
        case business = "Business"
    }

    enum PaymentMethod: String {
        case card = "Card"
        case cash = "Cash"
    }

    struct Trip {
        let to: String
        let distance: Double
        let carType: CarType

        func pricePerKm() -> Double {
            switch carType {
            case .economy:
                return 1.0
            case .comfort:
                return 1.5
            case .business:
                return 2.5
            }
        }

        func price() -> Double {
            3.0 + distance * pricePerKm()
        }
    }

    class Passenger {
        let name: String
        var balance: Double

        init(name: String, balance: Double) {
            self.name = name
            self.balance = balance
        }

        func pay(amount: Double, completion: @escaping (Bool, String) -> Void) {
            if amount > balance {
                completion(false, "Not enough money")
            } else {
                balance -= amount
                completion(true, "Paid. Balance: \(balance) ₾")
            }
        }
    }

    func printReceipt(passenger: Passenger, trip: Trip, payment: PaymentMethod, promo: (Double) -> Double) {
        let price = trip.price()
        let discountedPrice = promo(price)

        print("GeoRide Receipt")
        print("Passenger: \(passenger.name)")
        print("To: \(trip.to) (\(trip.carType.rawValue))")
        print("Price: \(price) ₾")
        print("After promo: \(discountedPrice) ₾")
        print("Payment: \(payment.rawValue)")

        switch payment {
        case .card:
            passenger.pay(amount: discountedPrice) { isPaid, message in
                print("\(isPaid ? "✅" : "❌") \(message)")
            }
        case .cash:
            print("Pay the driver in cash")
        }
    }

    let passenger = Passenger(name: "Nini", balance: 40.0)
    let trip = Trip(to: "Airport", distance: 18.0, carType: .comfort)

    printReceipt(passenger: passenger, trip: trip, payment: .card) { $0 * 0.8 }
    printReceipt(passenger: passenger, trip: trip, payment: .cash) { $0 * 0.8 }

    // პასუხი: struct-ში pay-ს mutating დასჭირდებოდა, ხოლო printReceipt-ის პარამეტრი მუდმივია,
    // ამიტომ ბალანსს ვერ შევცვლიდით. var ასლის შეცვლა კი თავდაპირველ მგზავრზე არ აისახებოდა.
}
