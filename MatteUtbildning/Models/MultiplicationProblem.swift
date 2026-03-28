import Foundation
import Observation

@Observable
@MainActor
final class MultiplicationProblem {
    let topNumber: Int      // 2-digit
    let bottomNumber: Int   // 1-digit
    let answer: Int
    let onesProduct: Int    // (topNumber % 10) * bottomNumber
    let carryValue: Int     // onesProduct / 10 (can be 0–8)
    let needsCarry: Bool
    let numberOfAnswerDigits: Int  // 2 or 3

    var enteredDigits: [Int?]      // [ones, tens, hundreds?]
    var enteredCarry: Int?
    var activeColumn: Int = 0
    var isEnteringCarry: Bool = false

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
        let prod = topNumber * bottomNumber
        self.answer = prod
        let ones = (topNumber % 10) * bottomNumber
        self.onesProduct = ones
        self.carryValue = ones / 10
        self.needsCarry = ones / 10 > 0
        let digits = prod >= 100 ? 3 : 2
        self.numberOfAnswerDigits = digits
        self.enteredDigits = Array(repeating: nil, count: digits)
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
        if activeColumn == 0 && needsCarry {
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
        enteredDigits = Array(repeating: nil, count: numberOfAnswerDigits)
        enteredCarry = nil
        activeColumn = 0
        isEnteringCarry = false
    }

    static func random() -> MultiplicationProblem {
        MultiplicationProblem(
            topNumber: Int.random(in: 11...49),
            bottomNumber: Int.random(in: 2...9)
        )
    }
}
