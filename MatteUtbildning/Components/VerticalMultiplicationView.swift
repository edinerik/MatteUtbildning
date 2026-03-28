import SwiftUI

struct VerticalMultiplicationView: View {
    let problem: MultiplicationProblem

    // All rows share this width so columns stay aligned
    private var gridWidth: CGFloat {
        CGFloat(problem.numberOfAnswerDigits) * 60
            + CGFloat(problem.numberOfAnswerDigits - 1) * 8
    }

    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            // Carry row — small box above the tens column of the top number
            if problem.needsCarry {
                row(prefix: { Color.clear.frame(width: 44) }) {
                    carryRow()
                }
                .padding(.bottom, 4)
            }

            // Top number (right-aligned inside gridWidth)
            row(prefix: { Color.clear.frame(width: 44) }) {
                numberRow(problem.topNumber)
                    .frame(width: gridWidth, alignment: .trailing)
            }

            // Bottom number with × sign (right-aligned inside gridWidth)
            row(prefix: {
                Text("×")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.purple)
                    .frame(width: 44)
            }) {
                numberRow(problem.bottomNumber)
                    .frame(width: gridWidth, alignment: .trailing)
            }

            // Divider spanning prefix + grid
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

    // MARK: - Row helper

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

    // MARK: - Sub-rows

    /// Carry cell sits above the tens column of the top number.
    /// In a 2-col grid: [carry][empty]
    /// In a 3-col grid: [empty][carry][empty]
    @ViewBuilder
    private func carryRow() -> some View {
        HStack(spacing: 8) {
            if problem.numberOfAnswerDigits == 3 {
                Color.clear.frame(width: 60, height: 36)   // hundreds placeholder
            }
            CarryCell(
                digit: problem.enteredCarry,
                isActive: problem.isEnteringCarry
            )
            .frame(width: 60)                               // tens column
            Color.clear.frame(width: 60, height: 36)        // ones placeholder
        }
    }

    /// Shows only the actual digits of `number` (no empty boxes for leading zeros).
    /// Right-alignment is handled by the caller via .frame(width: gridWidth, alignment: .trailing).
    @ViewBuilder
    private func numberRow(_ number: Int) -> some View {
        let digitCount = number >= 100 ? 3 : (number >= 10 ? 2 : 1)
        HStack(spacing: 8) {
            ForEach((0..<digitCount).reversed(), id: \.self) { col in
                let divisor = Int(pow(10.0, Double(col)))
                let digit = (number / divisor) % 10
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                        .frame(width: 60, height: 70)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
                        )
                    Text("\(digit)")
                        .font(.system(size: 38, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.1, green: 0.1, blue: 0.2))
                }
            }
        }
    }

    @ViewBuilder
    private func answerRow() -> some View {
        HStack(spacing: 8) {
            ForEach((0..<problem.numberOfAnswerDigits).reversed(), id: \.self) { col in
                let isActive = problem.activeColumn == col
                    && !problem.isComplete
                    && !problem.isEnteringCarry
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
    let problem = MultiplicationProblem(topNumber: 27, bottomNumber: 5)
    ZStack {
        Color.purple.opacity(0.15).ignoresSafeArea()
        VerticalMultiplicationView(problem: problem)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.85))
            )
    }
}
