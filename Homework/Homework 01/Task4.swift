import Playgrounds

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
