import gleam/io
import gleam/list
import gleam/string
import simplifile

// rgbrgbrgbr
// ?rv
// o??v???y
// ??bg?v??
// ??b?????
// ???

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "./input/4_dummy.txt")

  let barcodes =
  input
  |> string.trim
  |> string.split("\n")

  list.each(barcodes, fn(code) {
    io.println(code)
    let chars = string.split(code, "")
    get_smallest_sequence(chars)
  })
}


pub fn get_smallest_sequence(barcode: List(String)) -> String {
  case barcode {
    [x] -> x
    _ -> {
      x <>
    }
  }

}
