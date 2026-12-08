import Playgrounds

#Playground {
    let range = 1..<21
    var evensCount: Int = 0
    var sum: Int = 0
    
    for i in range {
        if i % 2 == 1 {
            continue
        }

        if i % 2 == 0 {
            evensCount += 1
            print(i)
        }

        sum += i
    }

    print("Even numbers: \(evensCount), sum: \(sum)")
    print("Range count: \(range.count)");
}