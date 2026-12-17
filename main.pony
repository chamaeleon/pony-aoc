use "format"
use "package:utilities"
use y2026 = "package:years/2026"

actor Main
    let _env: Env

    new create(env: Env) =>
        _env = env
        let days = [
            y2026.Day01(this, env); y2026.Day02(this, env)
            y2026.Day03(this, env)
        ]

        for day in days.values() do
            day.part1()
            day.part2()
        end

    be handle_result(result: Result iso) =>
        _env.out.write(result.year.string())
        _env.out.write(" Day " + Format.int[U32](result.day where width=2))
        _env.out.write(" Part " + result.part.string())
        _env.out.write(" : " + Format(result.result where width=16, align=AlignRight))
        _env.out.write("\n")
