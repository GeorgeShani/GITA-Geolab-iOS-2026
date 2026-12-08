import Playgrounds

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
