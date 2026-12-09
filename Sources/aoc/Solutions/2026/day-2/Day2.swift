public struct Day_2 {
    let waypoints = "roygbv"

    public func first(program: String) -> Int {
        var path = ""
        program.forEach({_ in path += waypoints})

        var cursor = 0
        var traveled = 0
        for p in program {
            while true {
                cursor += 1
                let i = path.index(path.startIndex, offsetBy: cursor)
                if (path[i] == p) {
                    traveled = cursor
                    break
                }
            }
        }

        return traveled
    }
}