import Playgrounds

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
