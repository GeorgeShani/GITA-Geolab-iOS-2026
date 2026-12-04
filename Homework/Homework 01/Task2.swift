import Playgrounds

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
