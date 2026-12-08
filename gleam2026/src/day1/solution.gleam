import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "../input/1.txt")

  let aaa = iterate(dict.new(), string.split(input, "\n"))

  let max = list.sort(dict.to_list(aaa), fn(a, b) { int.compare(b.1, a.1) })
  echo "max"
  print_first_three_multiplied_together(max)

  let min = list.sort(dict.to_list(aaa), fn(a, b) { int.compare(a.1, b.1) })
  echo "min"
  print_first_three_multiplied_together(min)
}

pub fn iterate(
  counts: dict.Dict(String, Int),
  numbers: List(String),
) -> dict.Dict(String, Int) {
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

pub fn print_first_three_multiplied_together(items: List(#(String, Int))) {
  let first_three = list.take(items, 3)
  echo list.fold(first_three, 1, fn(a, b) {
    a * result.unwrap(int.parse(b.0), 0)
  })
}
