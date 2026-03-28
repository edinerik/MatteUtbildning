import SwiftUI

struct NumberPad: View {
    let onDigit: (Int) -> Void

    private let rows: [[Int]] = [
        [1, 2, 3],
        [4, 5, 6],
        [7, 8, 9],
        [0]
    ]

    var body: some View {
        VStack(spacing: 12) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { digit in
                        NumberPadButton(digit: digit) {
                            onDigit(digit)
                        }
                    }
                }
            }
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.85))
                .shadow(color: .black.opacity(0.1), radius: 10, y: 4)
        )
    }
}

struct NumberPadButton: View {
    let digit: Int
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            action()
        }) {
            Text("\(digit)")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .frame(width: 80, height: 70)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(isPressed ? Color.blue.opacity(0.7) : Color.yellow.opacity(0.85))
                        .shadow(color: .orange.opacity(0.3), radius: 4, y: 3)
                )
                .foregroundStyle(Color.primary)
                .scaleEffect(isPressed ? 0.93 : 1.0)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
        .animation(.easeInOut(duration: 0.1), value: isPressed)
    }
}

#Preview {
    ZStack {
        Color.cyan.opacity(0.3).ignoresSafeArea()
        NumberPad { digit in
            print("Pressed: \(digit)")
        }
    }
}
