import Playgrounds

#Playground {
    let text: String = "3.14"

    let direct = Int(text)
    print("Int(\"\(text)\"): \(direct == nil ? "nil" : "has value")")

    if let decimal = Double(text) {
        print("Result: \(Int(decimal))")
    }
}
