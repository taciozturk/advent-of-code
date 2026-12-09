import Foundation

public enum Puzzle: String {
    case test, question
}

public struct Reader {
    var data: String

    public init() {
        data = ""
    }

    @discardableResult
    public mutating func read(year: Int, day: Int, puzzle: Puzzle) -> String {
        if let filepath = Bundle.module.path(forResource: puzzle.rawValue, ofType: "txt", inDirectory: "Inputs/\(year)/day-\(day)") {
            do {
                data = try String(contentsOfFile: filepath)
            } catch {
                print("cannot load contents")
            }
        } else {
            print("\(year)/day-\(day)/\(puzzle.rawValue).txt file not found")
        }

        return data
    }

    public mutating func readLines(year: Int, day: Int, puzzle: Puzzle) -> [String] {
        read(year: year, day: day, puzzle: puzzle)
        return data.split(separator: "\n").map(String.init)
    }

    public mutating func readLinesInt(year: Int, day: Int, puzzle: Puzzle) -> [Int] {
        read(year: year, day: day, puzzle: puzzle)
        return data.split(separator: "\n").map({Int($0)!})
    }
}