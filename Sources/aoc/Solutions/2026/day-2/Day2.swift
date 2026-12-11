public struct Day_2 {

    public static func first(program: String) -> Int {
        let waypoints = "roygbv"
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

    // rybryb -> rrbbyy
    // vrvbvg -> rvvvbg
    public static func second(program: String) -> Int {
        let waypoints = "roygbv"
        let prio = Array("rvbgyo")

        var newProgram: [Character] = []

        newProgram = program.filter({$0 == prio[0]}).map({$0})
        newProgram += program.filter({$0 == prio[1]}).map({$0})
        newProgram += program.filter({$0 == prio[2]}).map({$0})
        newProgram += program.filter({$0 == prio[3]}).map({$0})
        newProgram += program.filter({$0 == prio[4]}).map({$0})
        newProgram += program.filter({$0 == prio[5]}).map({$0})

        var path = ""
        newProgram.forEach({_ in path += waypoints})

        var cursor = 0
        var traveled = 0
        for p in newProgram {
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
