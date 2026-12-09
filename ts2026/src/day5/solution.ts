// [*7] [*8] [bksp] [0->1] [1->9] [oct] [8] [/2] [9]

const OPTIONS = [
	(a: number): number => {
		return a * 7
	},
	(a: number): number => {
		return a * 8
	},
	(a: number): number => {
		let str = a.toString()
		let result = str.length > 1 ? str.slice(0, -1) : "0"
		return parseFloat(result)
	},
	(a: number): number => {
		return parseFloat(a.toString().replaceAll("0", "1"))
	},
	(a: number): number => {
		return parseFloat(a.toString().replaceAll("1", "9"))
	},
	(a: number): number => {
		return parseFloat(a.toString(8))
	},
	(a: number): number => {
		return parseFloat(a.toString() + "8")
	},
	(a: number): number => {
		return Math.floor(a * 0.5)
	},
	(a: number): number => {
		return parseFloat(a.toString() + "9")
	}
]

// broken part 2 attempt :)

let possibilities: Set<number> = new Set()
for (const a of OPTIONS) {
	for (const b of OPTIONS) {
		for (const c of OPTIONS) {
			for (const d of OPTIONS) {
				for (const e of OPTIONS) {
					for (const f of OPTIONS) {
						for (const g of OPTIONS) {
							for (const h of OPTIONS) {
								let result = 0
								result = clean(a(result))
								result = clean(b(result))
								result = clean(c(result))
								result = clean(d(result))
								result = clean(e(result))
								result = clean(f(result))
								result = clean(g(result))
								result = clean(h(result))
								console.log("trying to add", result)
								possibilities.add(result)
							}
						}
					}
				}
			}
		}
	}
}

let total = Array.from(possibilities).reduce((acc, cv) => acc + cv, 0)
console.log(total)


function clean(a: number): number {
	return parseInt(a.toString().substring(0, 4))
}
