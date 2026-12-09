let code = "rgbrgbrg"

let sequence = ["r", "o", "y", "g", "b", "v"]

let candidate = code

let doesWork = true

let smallestAnswer = candidate

for (let i = candidate.length; i > 0; i--) {
	console.log(`testing ${candidate}`)
	if (doesItWork(candidate, code)) {
		smallestAnswer = candidate
		console.log("works")
	}
	candidate = candidate.slice(0, -1)
}
console.log(smallestAnswer)



function doesItWork(segment: string, code: string) {
	let codeLength = code.length
	let repeated = ""
	while (repeated.length < codeLength) {
		repeated += segment
	}

	let candidate = repeated.substring(0, codeLength)
	let matching = true
	for (let i = 0; i < code.length; i++) {
		if (candidate[i] !== code[i] || code[i] === "?") {
			matching = false
		}
	}
	return matching
}
