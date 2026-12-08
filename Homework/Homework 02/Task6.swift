import Playgrounds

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