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
    let answer = get_smallest_sequence(code, "r")
    io.println("found that " <> answer <> " fits for " <> code)
  })
}

pub fn get_smallest_sequence(barcode: String, candidate: String) -> String {
	let new_candidate = case string.last(candidate) {
		Ok("r")  -> string.drop_end(candidate, 1) <> "o"
		Ok("o")  -> string.drop_end(candidate, 1) <> "y"
		Ok("y")  -> string.drop_end(candidate, 1) <> "g"
		Ok("g")  -> string.drop_end(candidate, 1) <> "b"
		Ok("b")  -> string.drop_end(candidate, 1) <> "v"
		Ok("v") -> candidate <> "r"
		_ -> candidate
	}
  case does_code_fit(new_candidate, barcode) {
	  True -> new_candidate
	  False -> {
	  get_smallest_sequence(barcode, new_candidate)
	  }
  }
}

pub fn does_code_fit(candidate, rubric) -> Bool {
  let rubric_length = string.length(rubric)
  let testee =
    string.slice(
      candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate
        <> candidate,
      0,
      rubric_length,
    )
    io.println(testee <> " testing vs " <> rubric)
  list.zip(string.split(testee, ""), string.split(rubric, ""))
  |> list.all(fn(pair) {
    let #(a, b) = pair
    a == b
  })
}
