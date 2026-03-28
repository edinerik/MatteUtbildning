import SwiftUI

struct VerticalAdditionView: View {
    let problem: AdditionProblem

    // Fixed width of the digit grid: all rows share this to stay aligned
    private var gridWidth: CGFloat {
        CGFloat(problem.numberOfColumns) * 60 + CGFloat(max(0, problem.numberOfColumns - 1)) * 8
    }

    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            // Carry row — above the top number, tens column
            if problem.needsCarry && problem.numberOfColumns == 2 {
                row(prefix: { Color.clear.frame(width: 44) }) {
                    carryRow()
                }
                .padding(.bottom, 4)
            }

            // Top number row
            row(prefix: { Color.clear.frame(width: 44) }) {
                numberRow(number: problem.topNumber, cols: problem.numberOfColumns)
            }

            // Bottom number row with + sign
            row(prefix: {
                Text("+")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.orange)
                    .frame(width: 44)
            }) {
                numberRow(number: problem.bottomNumber, cols: problem.numberOfColumns)
            }

            // Divider line — spans prefix + grid
            Rectangle()
                .fill(Color(red: 0.1, green: 0.1, blue: 0.2).opacity(0.7))
                .frame(width: 44 + gridWidth, height: 3)
                .padding(.top, 8)

            Spacer().frame(height: 10)

            // Answer row
            row(prefix: { Color.clear.frame(width: 44) }) {
                answerRow()
            }
        }
        .padding(.horizontal, 24)
    }

    @ViewBuilder
    private func row<Prefix: View, Content: View>(
        prefix: () -> Prefix,
        @ViewBuilder content: () -> Content
    ) -> some View {
        HStack(alignment: .center, spacing: 0) {
            prefix()
            content()
        }
    }

    @ViewBuilder
    private func carryRow() -> some View {
        HStack(spacing: 8) {
            // Tens column: carry cell
            CarryCell(
                digit: problem.enteredCarry,
                isActive: problem.isEnteringCarry
            )
            .frame(width: 60)  // centered within tens column width

            // Ones column: empty placeholder
            Color.clear.frame(width: 60, height: 36)
        }
    }

    @ViewBuilder
    private func numberRow(number: Int, cols: Int) -> some View {
        HStack(spacing: 8) {
            ForEach((0..<cols).reversed(), id: \.self) { col in
                let divisor = Int(pow(10.0, Double(col)))
                let digit = (number / divisor) % 10
                let hasDigit = col == 0 || number >= divisor
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                        .frame(width: 60, height: 70)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
                        )
                    if hasDigit {
                        Text("\(digit)")
                            .font(.system(size: 38, weight: .bold, design: .rounded))
                            .foregroundStyle(Color(red: 0.1, green: 0.1, blue: 0.2))
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func answerRow() -> some View {
        HStack(spacing: 8) {
            ForEach((0..<problem.numberOfColumns).reversed(), id: \.self) { col in
                let isActive = problem.activeColumn == col && !problem.isComplete && !problem.isEnteringCarry
                NumberCell(
                    digit: problem.enteredDigits[col],
                    isActive: isActive,
                    isAnswer: true
                )
            }
        }
    }
}

#Preview {
    let problem = AdditionProblem(topNumber: 27, bottomNumber: 35)
    ZStack {
        Color.cyan.opacity(0.2).ignoresSafeArea()
        VerticalAdditionView(problem: problem)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.8))
            )
    }
}
