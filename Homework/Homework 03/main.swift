import Playgrounds

// MARK: - დავალება 1: მენიუ
#Playground("Task 1") {
    let menu: [String] = ["Pizza", "Burger", "Steak", "Pasta", "Cookie"]

    print("GeoEats Menu")
    print("Dishes: \(menu.count)")

    for (index, dish) in menu.enumerated() {
        print("\(index + 1). \(dish)")
    }

    let firstDish = menu.first ?? "-"
    let lastDish = menu[menu.count - 1]
    print("First: \(firstDish), last: \(lastDish)")
}

// MARK: - დავალება 2: კალათა
#Playground("Task 2") {
    var cart = [String]()

    cart.append("Pizza")
    cart.append("Lemonade")
    cart.append("Burger")

    print("Cart: \(cart)")

    cart.insert("Pasta", at: 0)

    print("Cart: \(cart)")

    let removedItem = cart.remove(at: 2)
    print("Removed: \(removedItem)")

    print("Cart: \(cart)")
    print("Items in cart: \(cart.count)")
}

// MARK: - დავალება 3: რჩეულები
#Playground("Task 3") {
    var favorites: Set<String> = ["Burger", "Steak"]

    let pizzaResult = favorites.insert("Pizza")
    print("Added Pizza: \(pizzaResult.inserted)")

    let burgerResult = favorites.insert("Burger")
    print("Added Burger: \(burgerResult.inserted)")

    if !burgerResult.inserted {
        print("Burger is already in favorites")
    }

    favorites.remove("Steak")

    print("Has Steak: \(favorites.contains("Steak"))")
    print("Favorites count: \(favorites.count)")
    print("Favorites: \(favorites.sorted())")
}

// MARK: - დავალება 4: ფასები
#Playground("Task 4") {
    var prices: [String: Double] = [
        "Pizza": 15.5,
        "Burger": 8.0,
        "Steak": 18.0,
        "Pasta": 7.5
    ]

    print("Pizza: \(prices["Pizza"] ?? 0.0) ₾")

    if let sushiPrice = prices["Sushi"] {
        print("Sushi: \(sushiPrice) ₾")
    } else {
        print("Sushi is not on the menu")
    }

    prices["Cookie"] = 3.0
    prices["Lemonade"] = 2.5

    prices["Burger"] = 9.0

    prices.removeValue(forKey: "Pasta")

    print("Dishes with price: \(prices.count)")

    for (dish, price) in prices {
        print("\(dish) — \(price) ₾")
    }
}

// MARK: - დავალება 5: პირველი ფუნქციები
#Playground("Task 5") {
    let prices: [String: Double] = [
        "Pizza": 15.5,
        "Burger": 9.0,
        "Steak": 18.0,
        "Cookie": 3.0,
        "Lemonade": 2.5
    ]

    func greetUser(name: String) {
        print("Hello, \(name)! What would you like to order today?")
    }

    func price(of dish: String, in priceList: [String: Double]) -> Double {
        return priceList[dish] ?? 0.0
    }

    greetUser(name: "Giorgi")

    print("Pizza — \(price(of: "Pizza", in: prices)) ₾")
    print("Sushi — \(price(of: "Sushi", in: prices)) ₾")
}

// MARK: - დავალება 6: კალათის ჯამი
#Playground("Task 6") {
    let prices: [String: Double] = [
        "Pizza": 15.5,
        "Burger": 9.0,
        "Steak": 18.0,
        "Cookie": 3.0,
        "Lemonade": 2.5
    ]

    let cart: [String] = ["Pizza", "Burger", "Lemonade", "Lemonade"]

    func cartTotal(_ cart: [String], prices: [String: Double]) -> Double {
        var total = 0.0

        for dish in cart {
            total += prices[dish] ?? 0.0
        }

        return total
    }

    func formatPrice(_ amount: Double) -> String {
        "\(amount) ₾"
    }

    print("Total: \(formatPrice(cartTotal(cart, prices: prices)))")
    print("Empty cart total: \(formatPrice(cartTotal([], prices: prices)))")

    // პასუხი: _ ნიშნავს, რომ პირველ პარამეტრს გარე სახელი არ აქვს და გამოძახებისას არ იწერება.
    // მის გარეშე გამოძახება იქნებოდა: cartTotal(cart: cart, prices: prices)
}

// MARK: - დავალება 7: მიტანის საფასური
#Playground("Task 7") {
    func deliveryFee(distance: Double, isExpress: Bool = false) -> Double {
        if distance < 1.0 {
            return 0.0
        }

        var fee = 2.0 + distance * 0.5

        if isExpress {
            fee += 3.0
        }

        return fee
    }

    print("4.0 km: \(deliveryFee(distance: 4.0)) ₾")
    print("4.0 km express: \(deliveryFee(distance: 4.0, isExpress: true)) ₾")

    let shortDistanceFee = deliveryFee(distance: 0.5)

    if shortDistanceFee == 0.0 {
        print("0.5 km: \(shortDistanceFee) ₾ (free)")
    } else {
        print("0.5 km: \(shortDistanceFee) ₾")
    }

    print("6.0 km: \(deliveryFee(distance: 6.0)) ₾")

    // პასუხი: default მნიშვნელობის გარეშე isExpress ყველა გამოძახებაში უნდა გადაგვეცა, თორემ კოდი არ დაკომპილირდებოდა.
    // მაგალითად: deliveryFee(distance: 4.0, isExpress: false)
}

// MARK: - დავალება 8: შეკვეთის შეჯამება და ანგარიშის გაყოფა
#Playground("Task 8") {
    let prices: [String: Double] = [
        "Pizza": 15.5,
        "Burger": 9.0,
        "Steak": 18.0,
        "Cookie": 3.0,
        "Lemonade": 2.5,
        "Pasta": 7.5
    ]

    let cart: [String] = ["Pasta", "Steak", "Lemonade", "Burger", "Cookie"]

    let friendsInput: String = "2"
    let wrongInput: String = "3.5"

    func orderSummary(
        cart: [String],
        prices: [String: Double]
    ) -> (count: Int, total: Double, mostExpensive: String) {
        var total = 0.0
        var highestPrice = -Double.infinity
        var mostExpensive = ""

        for dish in cart {
            let price = prices[dish] ?? 0.0

            total += price

            if price > highestPrice {
                highestPrice = price
                mostExpensive = dish
            }
        }

        return (cart.count, total, mostExpensive)
    }

    let summary = orderSummary(cart: cart, prices: prices)

    print("Items: \(summary.count)")
    print("Total: \(summary.total) ₾")
    print("Most expensive: \(summary.mostExpensive)")
    if summary.count > 0 {
        print("Average price: \(summary.total / Double(summary.count)) ₾")
    } else {
        print("Cart is empty")
    }

    let friends = Int(friendsInput) ?? 1

    print("Friends: \(friends)")

    if let number = Int(wrongInput) {
        print("Valid input: \(number)")
    } else {
        print("Invalid input: \(wrongInput)")
    }

    if friends > 0 {
        print("Each pays: \(summary.total / Double(friends)) ₾")

        print("Items per person (way 1): \(Double(summary.count / friends))")
        print("Items per person (way 2): \(Double(summary.count) / Double(friends))")
    } else {
        print("Number of friends must be greater than 0")
    }

    // პასუხი: Double(summary.count / friends)-ში ჯერ Int-ები იყოფა და წილადი ნაწილი იკარგება (2), მერე გადადის Double-ში (2.0).
    // Double(summary.count) / Double(friends) კი ათწილადებს ყოფს და 2.5-ს იძლევა. სწორია 2.5.
    // Int("3.5") არის nil, რადგან Int მხოლოდ მთელი რიცხვის ჩანაწერს გარდაქმნის.
}

// MARK: - დავალება 9: რაოდენობები
#Playground("Task 9") {
    let cart: [String] = [
        "Burger",
        "Lemonade",
        "Burger",
        "Pizza",
        "Burger",
        "Lemonade"
    ]

    func countItems(_ cart: [String]) -> [String: Int] {
        var quantities: [String: Int] = [:]

        for dish in cart {
            quantities[dish] = (quantities[dish] ?? 0) + 1
        }

        return quantities
    }

    func uniqueDishes(_ cart: [String]) -> Set<String> {
        var dishes = Set<String>()

        for dish in cart {
            dishes.insert(dish)
        }

        return dishes
    }

    let quantities = countItems(cart)
    let unique = uniqueDishes(cart)

    for dish in unique.sorted() {
        print("\(dish) x\(quantities[dish] ?? 0)")
    }

    print("Unique dishes: \(unique.count), total items: \(cart.count)")

    // პასუხი: Set მხოლოდ უნიკალურ ელემენტებს ინახავს, მასივი კი გამეორებებსაც.
    // ამიტომ Set-ის count არის 3 (სხვადასხვა კერძი), მასივის count კი 6 (ყველა ნივთი).
}

// MARK: - დავალება 10: პრომოკოდები და საბოლოო ჩეკი
#Playground("Task 10") {
    let prices: [String: Double] = [
        "Pizza": 15.5,
        "Burger": 9.0,
        "Steak": 18.0,
        "Cookie": 3.0,
        "Lemonade": 2.5,
        "Pasta": 7.5
    ]

    let cart: [String] = ["Pizza", "Burger", "Burger", "Lemonade"]

    func cartTotal(_ cart: [String], prices: [String: Double]) -> Double {
        var total = 0.0

        for dish in cart {
            total += prices[dish] ?? 0.0
        }

        return total
    }

    func deliveryFee(distance: Double, isExpress: Bool = false) -> Double {
        if distance < 1.0 {
            return 0.0
        }

        var fee = 2.0 + distance * 0.5

        if isExpress {
            fee += 3.0
        }

        return fee
    }

    func noPromo(_ total: Double) -> Double {
        total
    }

    func student25(_ total: Double) -> Double {
        total * 0.75
    }

    func happy5(_ total: Double) -> Double {
        total - 5.0
    }

    func applyPromo(
        to total: Double,
        promo: (Double) -> Double
    ) -> Double {
        promo(total)
    }

    func printReceipt(
        cart: [String],
        prices: [String: Double],
        distance: Double,
        promo: (Double) -> Double
    ) {
        let subtotal = cartTotal(cart, prices: prices)
        let discountedTotal = applyPromo(to: subtotal, promo: promo)
        let delivery = deliveryFee(distance: distance)
        let total = discountedTotal + delivery

        print("GeoEats Receipt")
        print("Items: \(cart.count)")
        print("Subtotal: \(subtotal) ₾")
        print("After promo: \(discountedTotal) ₾")
        print("Delivery: \(delivery) ₾")
        print("Total to pay: \(total) ₾")
        print("Thank you! Your order is on the way!")
    }

    let subtotal = cartTotal(cart, prices: prices)

    print("No promo: \(applyPromo(to: subtotal, promo: noPromo)) ₾")
    print("STUDENT25: \(applyPromo(to: subtotal, promo: student25)) ₾")
    print("HAPPY5: \(applyPromo(to: subtotal, promo: happy5)) ₾")

    print()

    printReceipt(
        cart: cart,
        prices: prices,
        distance: 4.0,
        promo: student25
    )

    // პასუხი: ფასდაკლების წესს ფუნქციად გადავცემთ, რომ applyPromo და printReceipt ნებისმიერ პრომოკოდთან შეუცვლელად მუშაობდეს.
    // ახალი პრომოკოდისთვის საკმარისია დავწეროთ ახალი (Double) -> Double ფუნქცია და გადავცეთ პარამეტრად.
}
