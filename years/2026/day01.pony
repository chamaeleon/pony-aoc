use root = "package:../.."
use "package:../../utilities"
use "collections"

use @atol[I64](str: Pointer[U8] tag)

type IdFrequency is FrequencyEntry[I64, U64]

actor Day01
    let _env: Env
    let _main: root.Main
    let _lines: Array[String]

    new create(main: root.Main, env: Env) =>
        _main = main
        _env = env
        _lines = try Storage.getlines(env, "input/2026/day01.txt")? else [] end

    fun parse_input(): Array[IdFrequency] =>
        // Create hashmap from id to number of occurences
        var frequency = Frequency[I64, U64]
        for line in _lines.values() do
            let value = @atol(line.cstring())
            frequency = frequency(value) = frequency.get_or_else(value, 0) + 1
        end

        // Create a tuple array of id and frequency
        let ids: Array[IdFrequency] = []
        for id in frequency.keys() do
            try ids.push(FrequencyEntry(id, frequency(id)?)) end
        end

        // Sort the array and return it
        Sort[Array[IdFrequency], IdFrequency](ids)

    be part1() =>
        let ids = parse_input()
        // Reverse the array so the ids are sorted in descending order of frequency
        ids.reverse_in_place()
        let result = try (ids(0)?.key * ids(1)?.key * ids(2)?.key).string() else "<INVALID INPUT>" end
        _main.handle_result(Result(2026, 1, 1, result))

    be part2() =>
        let ids = parse_input()
        let result = try (ids(0)?.key * ids(1)?.key * ids(2)?.key).string() else "<INVALID INPUT>" end
        _main.handle_result(Result(2026, 1, 1, result))
