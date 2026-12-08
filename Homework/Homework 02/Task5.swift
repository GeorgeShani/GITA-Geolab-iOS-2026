import Playgrounds

#Playground {
    var balance: Int = 1000
    let target: Int = 2000
    var years: Int = 0

    repeat {
        balance += balance / 10
        years += 1
    } while balance < target

    print("Years: \(years), balance: \(balance) ₾")
}
