import SwiftUI

@MainActor
struct MultiplicationView: View {
    @State private var problem: MultiplicationProblem = .random()
    @State private var showCelebration = false
    @State private var celebrationScale: CGFloat = 0.5
    @State private var wrongShake = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.92, green: 0.85, blue: 1.0),
                    Color(red: 1.0, green: 0.97, blue: 0.85)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Text("Ställ upp och räkna ut!")
                    .font(.system(size: 22, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.secondary)

                VStack(spacing: 12) {
                    VerticalMultiplicationView(problem: problem)
                        .padding(24)
                        .background(
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.white.opacity(0.85))
                                .shadow(color: .black.opacity(0.08), radius: 12, y: 4)
                        )
                        .offset(x: wrongShake ? -10 : 0)
                        .animation(
                            wrongShake
                                ? Animation.linear(duration: 0.05).repeatCount(5, autoreverses: true)
                                : .default,
                            value: wrongShake
                        )

                    if !problem.isComplete {
                        Text(hintText)
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundStyle(Color.purple.opacity(0.8))
                    }
                }

                Spacer()

                NumberPad { digit in
                    handleDigit(digit)
                }

                Spacer().frame(height: 8)
            }
            .padding(.horizontal, 20)

            if showCelebration {
                celebrationOverlay
            }
        }
        .navigationTitle("Multiplikation ×")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var hintText: String {
        if problem.isEnteringCarry {
            return "Skriv minnessiffran ovanför tiotalet!"
        }
        switch problem.activeColumn {
        case 0: return "Fyll i entalssiffran (till höger)"
        case 1: return "Fyll i tiotalsiffran"
        case 2: return "Fyll i hundratalsiffran (till vänster)"
        default: return ""
        }
    }

    private func handleDigit(_ digit: Int) {
        guard !problem.isComplete else { return }

        let wasEnteringCarry = problem.isEnteringCarry
        let colBefore = problem.activeColumn

        problem.enterDigit(digit)

        let correct: Bool
        if wasEnteringCarry {
            correct = digit == problem.carryValue
        } else {
            correct = problem.enteredDigits[colBefore] == problem.answerDigit(at: colBefore)
        }

        if !correct {
            withAnimation { wrongShake = true }
            Task {
                try? await Task.sleep(for: .milliseconds(350))
                wrongShake = false
                problem.undoCurrentEntry()
            }
            return
        }

        problem.advanceToNextStep()

        if problem.isCorrect {
            triggerCelebration()
        }
    }

    private func triggerCelebration() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
            showCelebration = true
            celebrationScale = 1.0
        }
    }

    private var celebrationOverlay: some View {
        ZStack {
            Color.black.opacity(0.35)
                .ignoresSafeArea()
                .onTapGesture { }

            VStack(spacing: 20) {
                Text("🎉")
                    .font(.system(size: 80))

                Text("Rätt!")
                    .font(.system(size: 56, weight: .black, design: .rounded))
                    .foregroundStyle(Color.white)
                    .shadow(color: .black.opacity(0.2), radius: 4)

                Text("\(problem.topNumber) × \(problem.bottomNumber) = \(problem.answer)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.9))

                Button(action: newProblem) {
                    Label("Nytt tal", systemImage: "arrow.clockwise")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .padding(.horizontal, 36)
                        .padding(.vertical, 14)
                        .background(Capsule().fill(Color.white))
                        .foregroundStyle(Color.purple)
                }
                .padding(.top, 8)
            }
            .scaleEffect(celebrationScale)
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 32)
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.85), Color.pink.opacity(0.85)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(radius: 20)
            )
            .padding(.horizontal, 30)
        }
        .transition(.opacity.combined(with: .scale(scale: 0.8)))
    }

    private func newProblem() {
        withAnimation(.easeOut(duration: 0.2)) {
            showCelebration = false
            celebrationScale = 0.5
        }
        Task {
            try? await Task.sleep(for: .milliseconds(250))
            problem = .random()
        }
    }
}

#Preview {
    NavigationStack {
        MultiplicationView()
    }
}
