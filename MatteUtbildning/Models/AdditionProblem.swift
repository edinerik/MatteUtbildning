import Foundation
import Observation

@Observable
@MainActor
final class AdditionProblem {
    let topNumber: Int
    let bottomNumber: Int
    let answer: Int

    var enteredDigits: [Int?]
    var enteredCarry: Int?
    var activeColumn: Int = 0
    var isEnteringCarry: Bool = false

    var needsCarry: Bool {
        (topNumber % 10) + (bottomNumber % 10) >= 10
    }

    var numberOfColumns: Int {
        answer >= 10 ? 2 : 1
    }

    var isComplete: Bool {
        guard enteredDigits.allSatisfy({ $0 != nil }) else { return false }
        if needsCarry { return enteredCarry != nil }
        return true
    }

    var isCorrect: Bool {
        guard isComplete else { return false }
        return enteredDigits.enumerated().allSatisfy { index, digit in
            digit == answerDigit(at: index)
        }
    }

    init(topNumber: Int, bottomNumber: Int) {
        self.topNumber = topNumber
        self.bottomNumber = bottomNumber
        self.answer = topNumber + bottomNumber
        let cols = (topNumber + bottomNumber) >= 10 ? 2 : 1
        self.enteredDigits = Array(repeating: nil, count: cols)
    }

    func answerDigit(at column: Int) -> Int {
        let divisor = Int(pow(10.0, Double(column)))
        return (answer / divisor) % 10
    }

    func enterDigit(_ digit: Int) {
        if isEnteringCarry {
            enteredCarry = digit
        } else {
            guard activeColumn < enteredDigits.count else { return }
            enteredDigits[activeColumn] = digit
        }
    }

    func advanceToNextStep() {
        if isEnteringCarry {
            isEnteringCarry = false
            if activeColumn < enteredDigits.count - 1 {
                activeColumn += 1
            }
            return
        }
        if activeColumn == 0 && needsCarry && numberOfColumns > 1 {
            isEnteringCarry = true
        } else if activeColumn < enteredDigits.count - 1 {
            activeColumn += 1
        }
    }

    func undoCurrentEntry() {
        if isEnteringCarry {
            enteredCarry = nil
        } else {
            enteredDigits[activeColumn] = nil
        }
    }

    func reset() {
        enteredDigits = Array(repeating: nil, count: numberOfColumns)
        enteredCarry = nil
        activeColumn = 0
        isEnteringCarry = false
    }

    static func random() -> AdditionProblem {
        let withCarry = Bool.random()

        if withCarry {
            let topOnes = Int.random(in: 2...9)
            let minBottom = max(1, 10 - topOnes)
            let bottomOnes = Int.random(in: minBottom...9)
            let useTens = Bool.random()
            let topTens = useTens ? Int.random(in: 1...4) : 0
            let bottomTens = useTens ? Int.random(in: 1...(9 - topTens)) : 0
            return AdditionProblem(topNumber: topTens * 10 + topOnes, bottomNumber: bottomTens * 10 + bottomOnes)
        } else {
            let topOnes = Int.random(in: 1...9)
            let bottomOnes = Int.random(in: 1...(9 - topOnes))
            let useTens = Bool.random()
            let topTens = useTens ? Int.random(in: 1...4) : 0
            let bottomTens = useTens ? Int.random(in: 1...(9 - topTens)) : 0
            return AdditionProblem(topNumber: topTens * 10 + topOnes, bottomNumber: bottomTens * 10 + bottomOnes)
        }
    }
}
