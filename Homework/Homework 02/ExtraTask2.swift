import Playgrounds

#Playground {
    var count: Int = 0

    for number in stride(from: 0, to: 100, by: 5) {
        print(number)
        count += 1
    }

    print("Count: \(count)")
}
