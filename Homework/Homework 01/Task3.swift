import Playgrounds

#Playground {
    let totalSeconds: Int = 10_000

    let hours = totalSeconds / 3600
    let minutes = (totalSeconds % 3600) / 60
    let seconds = totalSeconds % 60

    print("\(totalSeconds) seconds = \(hours) h \(minutes) min \(seconds) s")

    var steps: Int = 0
    steps += 3500
    steps += 4200
    steps *= 2
    steps -= 900

    let status = steps >= 10_000 ? "🎯 goal reached" : "keep walking"
    print("Steps today: \(steps) \(status)")
}
