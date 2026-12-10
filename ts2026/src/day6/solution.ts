const INPUT = `
11-14
9-31,5
26-9,11,3,7
31-7
14-3
20-3,7
5-11
`
let connections: Map<string, Set<string>> = new Map()

let lines = INPUT.trim().split("\n")
for (let line of lines) {
	const [id, values] = line.split("-")
	connections.set(id!, new Set(values!.split(",")))
}
for (const [id, neighbors] of connections) {
	for (const neighbor of neighbors) {
		if (!connections.has(neighbor)) {
			connections.set(neighbor, new Set<string>())
		}
		connections.get(neighbor)?.add(id)
	}
}
console.table(connections)
while (connections.size > 4) {
	let toPurge = []
	for (const [id, neighbors] of connections) {
		if (neighbors.size < 4) {
			connections.delete(id)
			toPurge.push(id)
		}
	}
	console.log("purging:",toPurge)
	for (const [id, neighbors] of connections) {
		for (let purgee of toPurge) {
			neighbors.delete(purgee)
		}
	}
}
console.table(connections)
