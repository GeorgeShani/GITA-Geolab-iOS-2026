import Playgrounds

#Playground {
    let visitorAge: Int = 19
    let visitorIsStudent: Bool = true
    let isWeekend: Bool = false
    let promoCode: String? = "GEOLAB"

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
    let visitorAge: Int = 70
    let visitorIsStudent: Bool = false
    let isWeekend: Bool = true
    let promoCode: String? = nil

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
