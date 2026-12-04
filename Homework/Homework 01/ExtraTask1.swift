import Playgrounds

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
