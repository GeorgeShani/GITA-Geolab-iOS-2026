import Playgrounds

#Playground {
    let nickname: String? = "Shano"
    let middleName: String? = nil

    print("Friends call me \(nickname ?? "No nickname")")
    print("Middle name: \(middleName ?? "No middle name")")
}
