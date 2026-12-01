package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

gizmo :: struct {
    id: string,
    count: int,
}

is_part_two := false

main :: proc() {
    for arg in os.args {
        is_part_two = arg == "1"
    }

    data, err := os.read_entire_file("input.txt", context.allocator)
    if err != nil {
        fmt.println("no file :(")
        return
    }
    defer delete(data, context.allocator)

    id_map := make(map[string]int)
    defer delete(id_map)

    data_string := string(data)
    for line in strings.split_lines_iterator(&data_string) {
        id_map[line] += 1
    }

    ordered_ids := make([dynamic]gizmo, 0, len(id_map))
    defer delete(ordered_ids)

    for id, val in id_map {
        append(&ordered_ids, gizmo{id, val})
    }

    slice.sort_by(ordered_ids[:], proc(x, y: gizmo) -> bool {
        if is_part_two {
            return x.count < y.count
        }

        return x.count > y.count
    })

    ans := 1
    for g in ordered_ids[0:3] {
        val, ok := strconv.parse_int(g.id)
        if !ok {
            fmt.println(":( That shouldn't happen")
        }

        ans *= val
    }

    fmt.println(ans)
}