use root = "package:../.."
use "itertools"
use "package:../../utilities"

actor Day02
    let _env: Env
    let _main: root.Main
    let _input: String

    new create(main: root.Main, env: Env) =>
        _main = main
        _env = env
        _input = try Storage.slurp(env, "input/2026/day02.txt")? else "" end

    fun value(ch: U8): I64? =>
        match ch
        | 'r' => 0
        | 'o' => 1
        | 'y' => 2
        | 'g' => 3
        | 'b' => 4
        | 'v' => 5
        else error end

    be part1() =>
        var distance: I64 = 0
        var current_waypoint: U8 = 'r'
        var current_value: I64= 0

        try current_value = value(current_waypoint)? end

        for next_waypoint in StringBytes(_input) do
            var travel_distance: I64
            var next_value: I64 = 0

            // If we fail to convert, continue
            try next_value = value(next_waypoint)? else continue end

            // Calculate travel distance from one waypoint to the next
            travel_distance = (((next_value - current_value) + 6).mod(6))

            // If the travel distance is 0, it's the same waypoint type,
            // so use max of 6
            if travel_distance == 0 then travel_distance = 6 end

            distance = distance + travel_distance
            current_waypoint = next_waypoint
            current_value = next_value
        end

        _main.handle_result(Result(2026, 2, 1, distance.string()))

    be part2() =>
        var distance= (6 * Iter(StringBytes(_input)).filter({(ch) => ch == 'r'}).count()).i64()
        var previous_value: I64 = 0
        var waypoint_value: I64 = 0

        for waypoint in StringBytes("vbgyo") do
            // Count the number of waypoints of the current type
            var waypoint_count = Iter(StringBytes(_input)).filter({(input_wp) => input_wp == waypoint}).count().i64()

            // If the current character is not found in the program, continue to the next
            if waypoint_count == 0 then continue end

            // If we fail to convert, continue
            try waypoint_value = value(waypoint)? else continue end

            // Do not include the waypoint we get after switching from one kind to the next
            // in the (6 * waypoint_count) expression
            waypoint_count = waypoint_count - 1

            // Travel distance when switching from one waypoint type to the next
            let travel_distance = ((waypoint_value - previous_value) + 6).mod(6)

            // Update distance with travel_distance plus 6 times the number of remaining waypoints
            distance = distance + travel_distance + (6 * waypoint_count)
            previous_value = waypoint_value
        end

        _main.handle_result(Result(2026, 2, 2, distance.string()))
