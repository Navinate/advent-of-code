const DEFINED = "is at"
const RELATIVE = "from"
const BETWEEN = "is between"

const INPUT =
`
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
`
type Instruction = {
	type: "defined" | "relative" | "between"
	coord?: [number, number]
	source?: string
	pair?: [string, string]
}

let instructions: Map<string, Instruction> = new Map()

for (const line of INPUT.split("\n")) {
	let [coord, rest] = splitAtFirstSpace(line)

	if (rest?.includes(DEFINED)) {
		let coords =
		instructions.set(coord, {type: "defined", coord})
	}
}

function splitAtFirstSpace(str: string) {
  const index = str.indexOf(" ");
  if (index === -1) return [str];

  return [str.slice(0, index), str.slice(index + 1)];
}
