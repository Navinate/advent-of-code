import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "../input/3.txt")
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
      set.fold(set_of_trees, 0, fn(outer_acc, coord_a) {
        set.fold(set_of_trees, outer_acc, fn(inner_acc, coord_b) {
          let dx = coord_b.0 - coord_a.0
          let dy = coord_b.1 - coord_a.1
          let sx = coord_a.0 + coord_b.0
          let sy = coord_a.1 + coord_b.1

          case coord_a != coord_b && int.is_even(dx + dy) {
            False -> inner_acc
            True -> {
              let coord_c = #({ sx - dy } / 2, { sy + dx } / 2)
              let coord_d = #({ sx + dy } / 2, { sy - dx } / 2)
              case
                set.contains(set_of_trees, coord_c)
                && set.contains(set_of_trees, coord_d)
              {
                True -> inner_acc + 1
                False -> inner_acc
              }
            }
          }
        })
      })
      / 4

  io.println("TOTAL: " <> int.to_string(total))
}
