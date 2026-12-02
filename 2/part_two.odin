package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

is_part_two := false

waypoints := [128]int {
    'r' = 1, 'o' = 2, 'y' = 3, 'g' = 4, 'b' = 5, 'v' = 6
}

main :: proc() {
    data, err := os.read_entire_file("input.txt", context.allocator)
    if err != nil {
        fmt.println("no file :(")
        return
    }
    defer delete(data, context.allocator)

    data_string := string(data)
    
    counts := make(map[rune]int)
    defer delete(counts)

    total_count := 0
    for c in data_string {
        counts[c] += 1

        total_count += 1
    }

    new_path := make([dynamic]rune, 0, total_count)
    defer delete(new_path)

    dist := 0
    curr_waypoint := 'r';

    for total_count > 0 {
        max_c := 'r'
        max_dist := 0;
        
        for c, count in counts {
            if count == 0 {
                continue
            }

            diff := calculate_dist(c, curr_waypoint)

            if diff > max_dist {
                max_dist = diff
                max_c = c
            }
        }

        counts[max_c] -= 1
        total_count -= 1

        append(&new_path, max_c)

        dist += calculate_dist(max_c, curr_waypoint)
        curr_waypoint = max_c
    }

    fmt.println(new_path)

    fmt.println(dist)
}

calculate_dist :: proc(c: rune, curr_waypoint: rune) -> int {
    curr_val := waypoints[curr_waypoint]
    next_val := waypoints[c]

    diff := next_val - curr_val;

    if diff == 0 {
        diff = 6
    } else if diff < 0 {
        diff = 6 + diff
    }

    return diff
}