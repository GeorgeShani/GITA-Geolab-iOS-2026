import Playgrounds

#Playground {
    let number: Int = 4729
    
    var n = number
    var digitCount: Int = 0
    var digitSum: Int = 0

    while n > 0 {
        digitSum += n % 10
        digitCount += 1
        n /= 10
    }

    print("\(number): digits \(digitCount), sum \(digitSum)")
}
