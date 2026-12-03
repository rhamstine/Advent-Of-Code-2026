package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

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

    data_string := string(data)
    
    grid: [dynamic][dynamic]int
    defer {
        for row in grid {
            delete(row)
        }

        delete(grid)
    }

    for line in strings.split_lines_iterator(&data_string) {
        row: [dynamic]int

        for c in line {
            grid_val := c == '#' ? 1 : 0

            append(&row, grid_val)
        }

        append(&grid, row)
    }

    square_count := 0

    rows := len(grid)
    cols := len(grid[0])

    for y in 0..<rows {
        for x in 0..<cols {
            square_count += count_squares(grid, x, y, rows, cols)
        }
    }

    fmt.println(square_count)
}

// This is horrible, awful, work; spare your eyes and please don't look at it.
count_squares :: proc(grid: [dynamic][dynamic]int, x: int, y: int, rows: int, cols: int) -> int {
    total := 0

    origin_x := x
    origin_y := y

    max_x := (cols-1) - x
    max_y := (rows-1) - y

    max_size := min(max_x, max_y)

    end_x := x + max_size
    end_y := y + max_size

    for end_x > origin_x {
        right_x := end_x
        right_y := origin_y
        
        left_x := origin_x
        left_y := end_y
        
        top_l := grid[origin_x][origin_y]
        top_r := grid[right_x][right_y]
        bot_l := grid[left_x][left_y]
        bot_r := grid[end_x][end_y]

        sum := top_l + top_r + bot_l + bot_r
        total += (sum == 4 ? 1 : 0)

        if is_part_two {
            rots := (end_x - origin_x)
            for r in 1..<rots {
                top_l = grid[origin_x + r][origin_y]
                top_r = grid[right_x][right_y + r]
                bot_l = grid[left_x][left_y - r]
                bot_r = grid[end_x - r][end_y]

                sum = top_l + top_r + bot_l + bot_r
                total += (sum == 4 ? 1 : 0)
            }
        }

        end_x -= 1
        end_y -= 1
    }

    return total
}