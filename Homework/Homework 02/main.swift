import Playgrounds

// MARK: - დავალება 1: ჯამი და ნამრავლი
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

// MARK: - დავალება 2: ლუწები continue-ით
#Playground {
    let range = 1..<21
    var evensCount: Int = 0
    var sum: Int = 0

    for i in range {
        if i % 2 == 1 { continue }
        evensCount += 1
        print(i)
        sum += i
    }

    print("Even numbers: \(evensCount), sum: \(sum)")
    print("Range count: \(range.count)")
}

// MARK: - დავალება 3: ვარსკვლავების კიბე
#Playground {
    let rows: Int = 5
    var starsCount: Int = 0

    for row in 1...rows {
        var rowString: String = ""

        for _ in 1...row {
            rowString += "⭐"
            starsCount += 1
        }

        print(rowString)
    }

    print("Rows: \(rows), stars: \(starsCount)")
}

// MARK: - დავალება 4: ციფრების ჯამი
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

// MARK: - დავალება 5: შევსება პროცენტით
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

// MARK: - დავალება 6: საგნების სია
#Playground {
    let subjects: [String] = ["მათემატიკა", "ფიზიკა", "ისტორია"]

    print("Count: \(subjects.count)")

    for (index, subject) in subjects.enumerated() {
        print("\(index + 1). \(subject)")
    }

    let firstSubject = subjects[0]
    let lastSubject = subjects[subjects.count - 1]

    print("First: \(firstSubject), last: \(lastSubject)")
}

// MARK: - დავალება 7: ჩარიცხვის შემოწმება
#Playground {
    let input: String = "84"
    let score = Int(input) ?? 0
    let passRange = 60...100

    let student = (name: "ნინი", score: score, passed: passRange.contains(score))

    print("Name: \(student.name)")
    print("Score: \(student.score)")
    print("Ratio: \(Double(student.score) / 100)")
    print("Passed: \(student.passed)")
    print("Range size: \(passRange.count)")

    let fallback = Int("abc") ?? 0
    print("Fallback: \(fallback)")
}

// MARK: - დამატებითი 1: FizzBuzz 1-დან 30-მდე
#Playground {
    for number in 1...30 {
        if number % 15 == 0 {
            print("FizzBuzz")
        } else if number % 3 == 0 {
            print("Fizz")
        } else if number % 5 == 0 {
            print("Buzz")
        } else {
            print(number)
        }
    }
}

// MARK: - დამატებითი 2: stride — 5-ის ბიჯით
#Playground {
    var count: Int = 0

    for number in stride(from: 0, to: 100, by: 5) {
        print(number)
        count += 1
    }

    print("Count: \(count)")
}

// MARK: - ბონუსი 1: stride — to თუ through?
#Playground {
    print("through:")
    for i in stride(from: 10, through: 0, by: -2) {
        print(i)
    }

    print("to:")
    for i in stride(from: 10, to: 0, by: -2) {
        print(i)
    }
}

// MARK: - ბონუსი 2: Int("3.14")
#Playground {
    let text: String = "3.14"

    let direct = Int(text)
    print("Int(\"\(text)\"): \(direct == nil ? "nil" : "has value")")

    if let decimal = Double(text) {
        print("Result: \(Int(decimal))")
    }
}

// MARK: - ბონუსი 3: ცარიელი დიაპაზონი
#Playground {
    var halfOpenRuns: Int = 0
    for _ in 0..<0 {
        halfOpenRuns += 1
    }

    var closedRuns: Int = 0
    for _ in 0...0 {
        closedRuns += 1
    }

    print("0..<0 runs: \(halfOpenRuns)")
    print("0...0 runs: \(closedRuns)")
}

// MARK: - ბონუსი 4: switch — შეფასების სისტემა
#Playground {
    let score: Int = 84

    switch score {
    case 90...100:
        print("A")
    case 75..<90:
        print("B")
    case 60..<75:
        print("C")
    case ..<60:
        print("D")
    default:
        print("Invalid score")
    }
}

// MARK: - ბონუსი 5: Set — უნიქალური ელემენტები
#Playground {
    let ids: [Int] = [3, 5, 3, 8, 5, 9, 3]
    let uniqueIds = Set(ids)

    print("Unique: \(uniqueIds.count)")
}
