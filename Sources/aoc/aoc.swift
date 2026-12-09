@main
struct aoc {
    static func main() {
        var reader = Reader()
        let data = reader.readLinesInt(year: 2026, day: 1)
        let answer = Day_1.first(data)
        print(answer)
    }
}
