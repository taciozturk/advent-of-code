@main
struct aoc {
    static func main() {
        var reader = Reader()
        let d = Day_2()
        reader.readLines(year: 2026, day: 2, puzzle: .test).forEach({ data in 
            print(d.first(program: data))
        })

        let p = reader.read(year: 2026, day: 2, puzzle: .question)
        let a = d.first(program: p)
        print(a)
    }
}
