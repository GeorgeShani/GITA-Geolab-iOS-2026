import Playgrounds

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
