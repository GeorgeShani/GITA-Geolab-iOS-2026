import Playgrounds

#Playground {
    let firstName: String = "George"
    let lastName: String = "Shanidze"
    var age: Int = 22
    let height: Double = 1.68
    let isStudent: Bool = true
    let favoriteChar: Character = "S"
    var city: String = "Tbilisi"

    let nickname: String? = "Shano"
    let middleName: String? = nil

    print("👤 \(firstName) \(lastName)")
    print("Age: \(age), height: \(height) m, student: \(isStudent), favorite letter: \(favoriteChar)")
    print("City: \(city)")

    if let nickname {
        print("Friends call me \(nickname)")
    } else {
        print("No nickname")
    }

    if let middleName {
        print("Middle name: \(middleName)")
    } else {
        print("No middle name")
    }

    city = "Batumi"
    age += 1
    print("A year later: \(firstName) is \(age) and lives in \(city)")
}
