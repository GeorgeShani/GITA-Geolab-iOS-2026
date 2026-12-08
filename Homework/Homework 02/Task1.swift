import Playgrounds

#Playground {
    var sum: Int = 0
    var product: Int = 1

    for i in 1...10 {
        sum += i
        product *= i
    }

    print("Sum: \(sum)")
    print("Product: \(product)")
}
