@main
struct aoc {
    static func main() {
        var reader = Reader()
        var data = reader.readLinesInt(year: 2026, day: 1, puzzle: .test)
        var answer = Day_1.first(data)
        print(answer)
        answer = Day_1.second(data)
        print(answer)

        data = reader.readLinesInt(year: 2026, day: 1, puzzle: .question)
        answer = Day_1.first(data)
        print(answer)
        answer = Day_1.second(data)
        print(answer)

    }
}
