import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string

import simplifile

// const input =
//   "#####
// #####
// #####
// #####
// #####"

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "./input/3.txt")
  let set_of_trees =
    input
    |> string.trim
    |> string.split("\n")
    |> list.index_fold(set.new(), fn(row_set, row, y) {
      row
      |> string.split("")
      |> list.index_fold(row_set, fn(acc_set, value, x) {
        case value == "#" {
          True -> {
            set.insert(acc_set, #(x, y))
          }
          False -> acc_set
        }
      })
    })

  let total =
    set.fold(set_of_trees, 0, fn(outer_acc: Int, coord1: #(Int, Int)) -> Int {
      set.fold(
        set_of_trees,
        outer_acc,
        fn(inner_acc: Int, coord2: #(Int, Int)) -> Int {
          case
            coord1 != coord2
            && coord2.0 > coord1.0
            && coord2.1 > coord1.1
            && coord2.1 - coord1.1 == coord2.0 - coord1.0
            && set.contains(set_of_trees, #(coord1.0, coord2.1))
            && set.contains(set_of_trees, #(coord2.0, coord1.1))
          {
            False -> inner_acc
            True -> {
              inner_acc + 1
            }
          }
        },
      )
    })

  io.println("TOTAL: " <> int.to_string(total))
}
