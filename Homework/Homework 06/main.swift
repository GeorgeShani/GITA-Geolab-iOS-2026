import Playgrounds

// MARK: - ტიპები და ფუნქციები

class Account {
    let owner: String
    private(set) var balance: Double
    private var history: [String] = []

    init(owner: String, balance: Double) {
        self.owner = owner
        self.balance = balance
    }

    convenience init(owner: String) {
        self.init(owner: owner, balance: 0.0)
    }

    func deposit(_ amount: Double) {
        guard amount > 0 else { return }

        balance += amount
        history.append("+\(amount)")
    }

    func withdraw(_ amount: Double) -> Bool {
        guard amount > 0, amount <= balance else {
            return false
        }

        balance -= amount
        history.append("-\(amount)")
        return true
    }

    func printHistory() {
        print("History: \(history.joined(separator: ", "))")
    }
}

class SavingsAccount: Account {
    let interestRate: Double

    init(owner: String, balance: Double, interestRate: Double) {
        self.interestRate = interestRate
        super.init(owner: owner, balance: balance)
    }

    convenience init(owner: String) {
        self.init(owner: owner, balance: 0.0, interestRate: 3.0)
    }

    func yearlyInterest() -> Double {
        balance * interestRate / 100
    }

    func addInterest() {
        deposit(yearlyInterest())
    }
}

extension Double {
    var asLari: String {
        "\(self) ₾"
    }
}

extension String {
    var firstName: String {
        if let first = split(separator: " ").first {
            return String(first)
        }

        return "Unknown"
    }

    var masked: String {
        "**** \(suffix(4))"
    }
}

extension Account {
    var isEmpty: Bool {
        balance == 0.0
    }

    func summary() -> String {
        "\(owner): \(balance.asLari)"
    }
}

extension Account: CustomStringConvertible {
    var description: String {
        summary()
    }
}

protocol PaymentMethod {
    var title: String { get }
    var limit: Double { get set }

    func fee(for amount: Double) -> Double
}

struct Card: PaymentMethod {
    let title = "Card"
    var limit: Double

    func fee(for amount: Double) -> Double {
        amount * 2 / 100
    }
}

struct Cash: PaymentMethod {
    let title = "Cash"
    var limit: Double

    func fee(for amount: Double) -> Double {
        0.0
    }
}

struct PhonePay: PaymentMethod {
    let title = "PhonePay"
    var limit: Double

    func fee(for amount: Double) -> Double {
        amount / 100
    }
}

class Customer: Hashable {
    let id: Int
    let name: String

    init(id: Int, name: String) {
        self.id = id
        self.name = name
    }

    static func == (lhs: Customer, rhs: Customer) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

class Terminal {
    let name: String
    private(set) var total = 0.0
    private var sales: [String] = []

    init(name: String) {
        self.name = name
    }

    convenience init() {
        self.init(name: "Main Terminal")
    }

    func sell(item: String, price: Double, using method: PaymentMethod) -> Bool {
        if price > method.limit {
            return false
        }

        total += price + method.fee(for: price)
        sales.append(item)
        return true
    }

    func printSales() {
        print("Sales: \(sales.joined(separator: ", "))")
    }
}

func checkout(amount: Double, method: PaymentMethod) {
    if amount > method.limit {
        print("\(method.title): limit \(method.limit.asLari) exceeded")
    } else {
        let fee = method.fee(for: amount)
        print("\(method.title): \(amount.asLari) + \(fee.asLari) = \((amount + fee).asLari)")
    }
}

func printReceipt(
    for customer: Customer,
    item: String,
    price: Double,
    terminal: Terminal,
    accounts: [Customer: Account],
    methods: [Customer: PaymentMethod]
) {
    print("GeoPay Receipt")
    print("Customer: \(customer.name.firstName)")
    print("Item: \(item), \(price.asLari)")

    if let method = methods[customer], let account = accounts[customer] {
        let fee = method.fee(for: price)
        print("Payment: \(method.title), fee \(fee.asLari)")

        if terminal.sell(item: item, price: price, using: method) {
            if account.withdraw(price + fee) {
                print("✅ Paid. Balance: \(account.balance.asLari)")
            } else {
                print("❌ Not enough money")
            }
        } else {
            print("❌ Limit exceeded")
        }
    } else {
        print("Customer not found")
    }
}

// MARK: - დავალება 1: პირველი ანგარიში
#Playground("Task 1") {
    let nini = Account(owner: "Nini", balance: 120.0)
    let ani = Account(owner: "Ani")

    print("\(nini.owner): \(nini.balance) ₾")
    print("\(ani.owner): \(ani.balance) ₾")

    // პასუხი: convenience init დამხმარე init-ია და ვალდებულია საქმე designated init-ს გადასცეს (self.init-ით), რომელიც ყველა ველს ავსებს.
    // self.init-ის გამოძახებამდე ობიექტი ჯერ ინიციალიზებული არ არის, ამიტომ balance-ს პირდაპირ ვერ მივანიჭებთ (კოდი არ დაკომპილირდება).
}

// MARK: - დავალება 2: დანაზოგის ანგარიში
#Playground("Task 2") {
    let nini = SavingsAccount(owner: "Nini", balance: 1000.0, interestRate: 5.0)
    let ani = SavingsAccount(owner: "Ani")

    print("\(nini.owner): \(nini.balance) ₾, rate \(nini.interestRate)%")
    print("\(ani.owner): \(ani.balance) ₾, rate \(ani.interestRate)%")
    print("Yearly interest: \(nini.yearlyInterest()) ₾")

    // პასუხი: Swift ითხოვს, რომ subclass-მა ჯერ საკუთარი ველები შეავსოს და მხოლოდ მერე გადავიდეს მშობლის init-ზე (two-phase initialization).
    // სხვაგვარად მშობლის init-ში გამოძახებულ გადაფარებულ მეთოდს შეუვსებელი interestRate-ის გამოყენება შეეძლებოდა.
}

// MARK: - დავალება 3: ბალანსის დაცვა
#Playground("Task 3") {
    let nini = Account(owner: "Nini", balance: 100.0)

    nini.deposit(50.0)
    let firstWithdraw = nini.withdraw(30.0)
    let secondWithdraw = nini.withdraw(500.0)

    print("Balance: \(nini.balance) ₾")
    print("First withdraw: \(firstWithdraw), second: \(secondWithdraw)")
    nini.printHistory()

    let ani = SavingsAccount(owner: "Ani", balance: 200.0, interestRate: 5.0)
    ani.addInterest()
    print("After interest: \(ani.balance) ₾")

    // პასუხი: ჩვეულებრივი var balance-ის შემთხვევაში ნებისმიერს შეეძლებოდა nini.balance = 1000000 დაწერა.
    // ასე deposit/withdraw-ს და შემოწმებას გვერდს აუვლიდა და history-შიც არაფერი ჩაიწერებოდა.
    // SavingsAccount history-ს ვერ ხედავს, რადგან ის private-ია: ჩანს მხოლოდ Account-ში (და იმავე ფაილის მის extension-ებში), subclass-ში კი არა.
}

// MARK: - დავალება 4: ფორმატირება
#Playground("Task 4") {
    let price = 25.5
    let fullName = "Nini Beridze"
    let cardNumber = "4111111111114417"
    let emptyName = ""

    print(price.asLari)
    print(fullName.firstName)
    print(cardNumber.masked)
    print(emptyName.firstName)

    // პასუხი: computed property მნიშვნელობას არ ინახავს, ყოველ მიმართვაზე თავიდან ითვლის. stored property კი ობიექტის მეხსიერებაში ინახება.
    // extension-ს ტიპის მეხსიერების სტრუქტურის შეცვლა არ შეუძლია, ამიტომ var x = 0 ტიპის ველს ვერ დაამატებს.
}

// MARK: - დავალება 5: Extension საკუთარ კლასზე
#Playground("Task 5") {
    let accounts: [Account] = [
        Account(owner: "Nini", balance: 120.0),
        Account(owner: "Ani"),
        SavingsAccount(owner: "Gio", balance: 1000.0, interestRate: 5.0)
    ]

    var emptyCount = 0

    for account in accounts {
        print(account.summary())

        if account.isEmpty {
            emptyCount += 1
        }
    }

    print("Empty accounts: \(emptyCount)")

    // პასუხი: SavingsAccount Account-ის შვილი კლასია და მემკვიდრეობით იღებს მის ყველა წევრს, მათ შორის extension-ით დამატებულსაც.
}

// MARK: - დავალება 6: გადახდის მეთოდები
#Playground("Task 6") {
    let amount = 200.0

    var card = Card(limit: 1000.0)
    let cash = Cash(limit: 300.0)
    let phonePay = PhonePay(limit: 500.0)

    let methods: [PaymentMethod] = [card, cash, phonePay]

    for method in methods {
        print("\(method.title): fee \(method.fee(for: amount).asLari), limit \(method.limit.asLari)")
    }

    card.limit = 1500.0
    print("New card limit: \(card.limit.asLari)")

    // პასუხი: { get } ნიშნავს, რომ ველი მინიმუმ წასაკითხი უნდა იყოს, { get set } კი წასაკითხიც და შესაცვლელიც.
    // { get } მოთხოვნას let-იც აკმაყოფილებს, ამიტომ title let-ია. limit-ს { get set } აქვს, ამიტომ var უნდა იყოს.
}

// MARK: - დავალება 7: Protocol როგორც ტიპი
#Playground("Task 7") {
    let purchase = 400.0

    let methods: [PaymentMethod] = [
        Card(limit: 1000.0),
        Cash(limit: 300.0),
        PhonePay(limit: 500.0)
    ]

    var availableCount = 0

    for method in methods {
        checkout(amount: purchase, method: method)

        if purchase <= method.limit {
            availableCount += 1
        }
    }

    print("Available methods: \(availableCount) of \(methods.count)")

    // პასუხი: [PaymentMethod]-ში სამივე ტიპი ერთად ინახება, ამიტომ ერთი ციკლი და ერთი checkout საკმარისია და კოდი არ მეორდება.
    // მე-4 მეთოდისთვის მხოლოდ PaymentMethod-ის შემსრულებელი ახალი struct და მისი მასივში ჩამატება დაგვჭირდებოდა, checkout არ შეიცვლებოდა.
}

// MARK: - დავალება 8: მომხმარებელი როგორც key
#Playground("Task 8") {
    let nini = Customer(id: 1, name: "Nini Beridze")
    let ani = Customer(id: 2, name: "Ani Kapanadze")
    let sameNini = Customer(id: 1, name: "Nini B.")

    print("nini == sameNini: \(nini == sameNini)")
    print("nini == ani: \(nini == ani)")

    var methods: [Customer: PaymentMethod] = [
        nini: Card(limit: 1000.0),
        ani: Cash(limit: 300.0)
    ]

    if let method = methods[sameNini] {
        print("Found: \(method.title)")
    }

    methods[sameNini] = PhonePay(limit: 500.0)
    print("Customers: \(methods.count)")

    if let method = methods[nini] {
        print("\(nini.name.firstName) now pays with \(method.title)")
    }

    // პასუხი: nini-ს და sameNini-ს ერთი და იგივე id აქვთ, ამიტომ Dictionary მათ ერთ key-დ თვლის: მნიშვნელობას ცვლის და ახალს არ ამატებს.
    // hash-ში name რომ ყოფილიყო, ტოლ ობიექტებს სხვადასხვა hash ექნებოდათ, რაც Hashable-ის წესს არღვევს.
    // მაშინ sameNini-ით ძებნა შეიძლება nini-ს ვეღარ იპოვიდა და Dictionary-ში მესამე ჩანაწერი გაჩენილიყო (შედეგი არაპროგნოზირებადია).
}

// MARK: - დავალება 9: ტერმინალი
#Playground("Task 9") {
    let mainTerminal = Terminal()
    let kiosk = Terminal(name: "Airport Kiosk")

    print("\(mainTerminal.name), \(kiosk.name)")

    let cash = Cash(limit: 300.0)
    let card = Card(limit: 1000.0)

    let coffeeSold = mainTerminal.sell(item: "Coffee", price: 5.0, using: cash)
    let bagSold = mainTerminal.sell(item: "Laptop bag", price: 400.0, using: card)
    let sneakersSold = mainTerminal.sell(item: "Sneakers", price: 350.0, using: cash)

    print("\(coffeeSold) \(bagSold) \(sneakersSold)")
    print("Total: \(mainTerminal.total.asLari)")
    mainTerminal.printSales()

    // პასუხი: sell-ის პარამეტრი PaymentMethod-ია, ამიტომ ტერმინალი ნებისმიერ მეთოდს იღებს (Card, Cash, PhonePay და მომავალში დამატებულსაც).
    // Card რომ ყოფილიყო, მხოლოდ ბარათს მიიღებდა. terminal.total = 0 არ შეიძლება, რადგან total private(set)-ია: გარედან მხოლოდ იკითხება.
}

// MARK: - დავალება 10: საბოლოო ჩეკი
#Playground("Task 10") {
    let nini = Customer(id: 1, name: "Nini Beridze")
    let ani = Customer(id: 2, name: "Ani Kapanadze")
    let sameNini = Customer(id: 1, name: "Nini B.")

    let accounts: [Customer: Account] = [
        nini: SavingsAccount(owner: "Nini", balance: 500.0, interestRate: 4.0),
        ani: Account(owner: "Ani", balance: 100.0)
    ]

    let methods: [Customer: PaymentMethod] = [
        nini: Card(limit: 1000.0),
        ani: Cash(limit: 300.0)
    ]

    let terminal = Terminal()

    printReceipt(for: nini, item: "Laptop bag", price: 400.0, terminal: terminal, accounts: accounts, methods: methods)
    printReceipt(for: ani, item: "Sneakers", price: 350.0, terminal: terminal, accounts: accounts, methods: methods)
    printReceipt(for: sameNini, item: "Coffee", price: 50.0, terminal: terminal, accounts: accounts, methods: methods)

    if let account = accounts[nini] {
        print(account)
    }

    print("Terminal total: \(terminal.total.asLari)")
    terminal.printSales()

    // პასუხი: Dictionary key-ს ობიექტის იდენტობით კი არა, hash(into:)-ითა და ==-ით ეძებს.
    // hash(into:) ერთი და იმავე id-სთვის ერთსა და იმავე hash-ს იძლევა, == კი ადასტურებს, რომ sameNini და nini ტოლია.

    // ბონუსი: print(account) ბეჭდავს იმავეს, რასაც summary() (Nini: 41.0 ₾), რადგან Account CustomStringConvertible-ია
    // და print მის description-ს იყენებს, description კი summary()-ს აბრუნებს.
}
