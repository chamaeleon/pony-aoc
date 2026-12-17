use root = "package:../.."
use "package:../../utilities"

actor Day03
    let _env: Env
    let _main: root.Main
    let _input: Array[String]

    new create(main: root.Main, env: Env) =>
        _env = env
        _main = main
        _input = try Storage.getlines(env, "input/2026/day03.txt")? else [] end

    fun count_squares_1(row: USize, col: USize): USize =>
        var count: USize = 0
        var length: USize = 1
        try
            while (col + length) < _input(row)?.size() do
                if
                    (_input(row)?(col + length)? == '#') and
                    (_input(row + length)?(col)? == '#') and
                    (_input(row + length)?(col + length)? == '#')
                then
                    count = count + 1
                end
                length = length + 1
            end
        end
        count

    be part1() =>
        var squares: USize = 0
        var row: USize = 0

        while row < _input.size() do
            var col: USize = 0
            try
                while col < _input(row)?.size() do
                    try
                        if _input(row)?(col)? == '#' then
                            squares = squares + count_squares_1(row, col)
                        end
                    end
                    col = col + 1
                end
            end
            row = row + 1
        end

        _main.handle_result(Result(2026, 3, 1, squares.string()))

    fun check_square(row: USize, col: USize, length: USize, shift: USize): Bool? =>
        let r1 = row + shift
        let c1 = col + (length - shift)
        let r2 = row + (length - shift)
        let c2 = col - shift
        let r3 = r2 + shift
        let c3 = c2 + (length - shift) 

        (_input(r1)?(c1)? == '#') and (_input(r2)?(c2)? == '#') and (_input(r3)?(c3)? == '#')

    fun count_squares_2(row: USize, col: USize): USize =>
        var count: USize = 0
        var length: USize = 1
        var shift: USize = 0

        try
            while length < _input(row)?.size() do
                shift = 0
                while shift < length do
                    try
                        if check_square(row, col, length, shift)? then
                            count = count + 1
                        end
                    end
                    shift = shift + 1
                end
                length = length + 1
            end
        end

        count

    be part2() =>
        var squares: USize = 0
        var row: USize = 0

        while row < _input.size() do
            var col: USize = 0
            try
                while col < _input(row)?.size() do
                    try
                        if _input(row)?(col)? == '#' then
                            squares = squares + count_squares_2(row, col)
                        end
                    end
                    col = col + 1
                end
            end
            row = row + 1
        end

        _main.handle_result(Result(2026, 3, 2, squares.string()))
