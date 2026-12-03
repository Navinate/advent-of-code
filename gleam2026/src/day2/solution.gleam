import gleam/order
import gleam/dict
import gleam/list
import gleam/string

const input = "rbvgvg"
pub fn main() {
    let program = input
    |> string.split("")

    let pre_calc_steps =
    dict.new()
    |> dict.insert("r", dict.from_list([#("r", 6),#("o", 1),#("y", 2),#("g", 3),#("b", 4),#("v", 5)]))
    |> dict.insert("o", dict.from_list([#("r", 5),#("o", 6),#("y", 1),#("g", 2),#("b", 3),#("v", 4)]))
    |> dict.insert("y", dict.from_list([#("r", 4),#("o", 5),#("y", 6),#("g", 1),#("b", 2),#("v", 3)]))
    |> dict.insert("g", dict.from_list([#("r", 3),#("o", 4),#("y", 5),#("g", 6),#("b", 1),#("v", 2)]))
    |> dict.insert("b", dict.from_list([#("r", 2),#("o", 3),#("y", 4),#("g", 5),#("b", 6),#("v", 1)]))
    |> dict.insert("v", dict.from_list([#("r", 1),#("o", 2),#("y", 3),#("g", 4),#("b", 5),#("v", 6)]))

    echo step("r", program, 0, pre_calc_steps)

    let cost = dict.new()
    |> dict.insert("r", 6)
    |> dict.insert("o", 1)
    |> dict.insert("y", 2)
    |> dict.insert("g", 3)
    |> dict.insert("b", 4)
    |> dict.insert("v", 5)


    let re_ordered_program = program
    |> list.sort(fn(x,y){
        let assert Ok(x_cost) = dict.get(cost, x)
        let assert Ok(y_cost) = dict.get(cost, y)
        case x_cost == y_cost {
            True -> order.Eq
            False -> case x_cost > y_cost {
                True -> order.Lt
                False -> order.Gt
            }
        }
    })

    echo re_ordered_program
    echo step("r", re_ordered_program, 0, pre_calc_steps)
}

pub fn step(current_pos: String, program: List(String), distance: Int, pre_calc_steps) {
    case list.is_empty(program) {
        False -> {
            let assert Ok(next_move) = list.first(program)
            let assert Ok(aaa) = dict.get(pre_calc_steps, current_pos)
            let assert Ok(bbb) = dict.get(aaa, next_move)
            let new_distance = bbb + distance
            let #(first_list,rest) = list.split(program, 1)
            let assert Ok(first) = list.first(first_list)
            step(first, rest, new_distance, pre_calc_steps)
        }
        True -> {
            distance
        }
    }

}