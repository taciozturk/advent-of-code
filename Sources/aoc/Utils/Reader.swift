import Foundation

public struct Reader {
    var data: String

    public init() {
        data = ""
    }

    @discardableResult
    public mutating func read(year: Int, day: Int) -> String {
        if let filepath = Bundle.module.path(forResource: "data", ofType: "txt", inDirectory: "Inputs/\(year)/day-\(day)") {
            do {
                data = try String(contentsOfFile: filepath)
            } catch {
                print("cannot load contents")
            }
        } else {
            print("\(year)/day-\(day)/data.txt file not found")
        }

        return data
    }

    public mutating func readLines(year: Int, day: Int) -> [String] {
        read(year: year, day: day)
        return data.split(separator: "\n").map(String.init)
    }

    public mutating func readLinesInt(year: Int, day: Int) -> [Int] {
        read(year: year, day: day)
        return data.split(separator: "\n").map({Int($0)!})
    }
}