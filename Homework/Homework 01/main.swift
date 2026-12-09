import Playgrounds

// MARK: - დავალება 1: ჩემი პროფილი
#Playground {
    let firstName: String = "George"
    let lastName: String = "Shanidze"
    var age: Int = 22
    let height: Double = 1.68
    let isStudent: Bool = true
    let favoriteChar: Character = "S"
    var city: String = "Tbilisi"

    let nickname: String? = "Shano"
    let middleName: String? = nil

    print("👤 \(firstName) \(lastName)")
    print("Age: \(age), height: \(height) m, student: \(isStudent), favorite letter: \(favoriteChar)")
    print("City: \(city)")

    if let nickname {
        print("Friends call me \(nickname)")
    } else {
        print("No nickname")
    }

    if let middleName {
        print("Middle name: \(middleName)")
    } else {
        print("No middle name")
    }

    city = "Batumi"
    age += 1
    print("A year later: \(firstName) is \(age) and lives in \(city)")
}

// MARK: - დავალება 2: მაღაზიის ჩეკი
#Playground {
    let breadPrice: Int = 150
    let milkPrice: Int = 345
    let cheesePrice: Int = 1290

    let breadCount: Int = 2
    let milkCount: Int = 3
    let cheeseCount: Int = 1

    var total: Int = 0
    total += breadPrice * breadCount
    total += milkPrice * milkCount
    total += cheesePrice * cheeseCount

    print("Total: \(total / 100) ₾ \(total % 100) tetri")

    let hasLoyaltyCard: Bool = true

    if total > 2000 && hasLoyaltyCard {
        total -= 200
        print("Discount applied ✅")
    } else {
        print("No discount")
    }

    print("To pay: \(total / 100) ₾ \(total % 100) tetri")
}

// MARK: - დავალება 3: დრო და ნაბიჯები
#Playground {
    let totalSeconds: Int = 10_000

    let hours = totalSeconds / 3600
    let minutes = (totalSeconds % 3600) / 60
    let seconds = totalSeconds % 60

    print("\(totalSeconds) seconds = \(hours) h \(minutes) min \(seconds) s")

    var steps: Int = 0
    steps += 3500
    steps += 4200
    steps *= 2
    steps -= 900

    let status = steps >= 10_000 ? "🎯 goal reached" : "keep walking"
    print("Steps today: \(steps) \(status)")
}

// MARK: - დავალება 4: კინოთეატრის ბილეთი
func printTicket(visitorAge: Int, visitorIsStudent: Bool, isWeekend: Bool, promoCode: String?) {
    var ticketPrice: Int = visitorAge < 12 || visitorAge >= 65 ? 6 : 12

    if visitorIsStudent && !isWeekend {
        ticketPrice -= 3
    }

    if let promoCode {
        print("Promo code \(promoCode) applied")
        ticketPrice -= 2
    } else {
        print("No promo code")
    }

    let ticketType = ticketPrice < 12 ? "reduced" : "full"
    print("Ticket: \(ticketPrice) ₾ (\(ticketType))")
}

#Playground {
    printTicket(visitorAge: 19, visitorIsStudent: true, isWeekend: false, promoCode: "GEOLAB")
    printTicket(visitorAge: 70, visitorIsStudent: false, isWeekend: true, promoCode: nil)
}

// MARK: - დამატებითი 1: ტემპერატურა
#Playground {
    let celsius: Double = 36.6

    let fahrenheit = celsius * 9 / 5 + 32
    let kelvin = celsius + 273.15

    print("Celsius: \(celsius)")
    print("Fahrenheit: \(fahrenheit)")
    print("Kelvin: \(kelvin)")

    let state = celsius >= 37.0 ? "🤒 fever" : "🙂 normal"
    print(state)
}

// MARK: - დამატებითი 2: გაცვლა მესამე ცვლადის გარეშე
#Playground {
    var a = 7
    var b = 12

    a = a + b
    b = a - b
    a = a - b

    print("a = \(a), b = \(b)")
}

// MARK: - ბონუსი 1: ტიპის კონვერტაცია (Type Conversion)
#Playground {
    let price: Double = 2.5
    let count: Int = 3

    let total = price * Double(count)

    print("Total: \(total)")
}

// MARK: - ბონუსი 2: ?? ოპერატორი
#Playground {
    let nickname: String? = "Shano"
    let middleName: String? = nil

    print("Friends call me \(nickname ?? "No nickname")")
    print("Middle name: \(middleName ?? "No middle name")")
}
