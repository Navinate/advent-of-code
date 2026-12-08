let code = "r?b?gb???"

let sequence = ["r", "o", "y", "g", "b", "v"]

let answer = code

let doesWork = true

while (doesWork) {
	let newAnswer = answer.slice(0, -1)
	console.log("trying",newAnswer)
	if (!doesItWork(newAnswer, code)) {
		console.log(newAnswer, "doesnt work")
		console.log(answer, "is the last thing to work")
		break
	}
	answer = newAnswer
}



function doesItWork(segment: string, code: string) {
	let codeLength = code.length
	let repeated = ""
	while (repeated.length < codeLength) {
		repeated += segment
	}

	let candidate = repeated.substring(0, codeLength)
	let matching = true
	for (let i = 0; i < code.length; i++) {
		if (candidate[i] !== code[i]) {
			matching = false
		}
	}
	return matching
}
