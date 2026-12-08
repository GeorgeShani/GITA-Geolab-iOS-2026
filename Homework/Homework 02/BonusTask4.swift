import Playgrounds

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
