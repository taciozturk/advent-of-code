@main
struct aoc {
    static func main() {
        var reader = Reader()

        let p = reader.read(year: 2026, day: 2, puzzle: .question)
        let a = Day_2.second(program: p)
        print(a)

    }
}
