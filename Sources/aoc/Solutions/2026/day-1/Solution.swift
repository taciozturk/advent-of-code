public struct Day_1 {
    public static func first(_ data: [Int]) -> Int{
        let result = data
            .reduce(into: [:], { counts, item in 
                counts[item, default: 0] += 1
            })
            .sorted(by: {
                $0.value > $1.value
            })
            .prefix(3)
            .map({
                $0.key
            })
            .reduce(into: 1, { total, number in
                total *= number
            })

        return result
    }

    public static func second(_ data: [Int]) -> Int{
        let result = data
            .reduce(into: [:], { counts, item in 
                counts[item, default: 0] += 1
            })
            .sorted(by: {
                $0.value < $1.value
            })
            .prefix(3)
            .map({
                $0.key
            })
            .reduce(into: 1, { total, number in
                total *= number
            })

        return result
    }
}