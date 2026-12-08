import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/pair
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "../input/1.txt")

  let assert Ok(numbers) =
    input
    |> string.trim()
    |> string.split("\n")
    |> list.try_map(int.parse)

  let counts = iterate(dict.new(), numbers)

  let max = list.sort(dict.to_list(counts), fn(a, b) { int.compare(b.1, a.1) })
  io.println("max: " <> int.to_string(product_of_first_three(max)))

  let min = list.sort(dict.to_list(counts), fn(a, b) { int.compare(a.1, b.1) })
  io.println("min: " <> int.to_string(product_of_first_three(min)))
}

pub fn iterate(
  counts: dict.Dict(Int, Int),
  numbers: List(Int),
) -> dict.Dict(Int, Int) {
  case numbers {
    [first, ..rest] -> {
      let amount = result.unwrap(dict.get(counts, first), 0) + 1
      iterate(dict.insert(counts, first, amount), rest)
    }
    [] -> {
      counts
    }
  }
}

pub fn product_of_first_three(items: List(#(Int, Int))) -> Int {
  items
  |> list.take(3)
  |> list.map(pair.first)
  |> int.product
}
