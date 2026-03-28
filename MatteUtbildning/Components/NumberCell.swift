import SwiftUI

struct NumberCell: View {
    let digit: Int?
    let isActive: Bool
    let isAnswer: Bool

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(backgroundColor)
                .frame(width: 60, height: 70)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(borderColor, lineWidth: isActive ? 3 : 1.5)
                )
                .shadow(color: isActive ? Color.blue.opacity(0.4) : .clear, radius: 6)

            if let digit {
                Text("\(digit)")
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                    .foregroundStyle(isAnswer ? Color.blue : Color(red: 0.1, green: 0.1, blue: 0.2))
            } else if isActive {
                Text("?")
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.blue.opacity(0.5))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isActive)
    }

    private var backgroundColor: Color {
        if isAnswer {
            return isActive ? Color.blue.opacity(0.1) : Color.white
        }
        return Color.white
    }

    private var borderColor: Color {
        if isActive { return Color.blue }
        return Color.gray.opacity(0.4)
    }
}

struct CarryCell: View {
    let digit: Int?
    let isActive: Bool

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(isActive ? Color.orange.opacity(0.15) : Color.white)
                .frame(width: 36, height: 36)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(isActive ? Color.orange : Color.gray.opacity(0.4), lineWidth: isActive ? 2.5 : 1.5)
                )
                .shadow(color: isActive ? Color.orange.opacity(0.4) : .clear, radius: 4)

            if let digit {
                Text("\(digit)")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.orange)
            } else if isActive {
                Text("?")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.orange.opacity(0.5))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isActive)
    }
}

#Preview {
    VStack(spacing: 12) {
        HStack {
            CarryCell(digit: nil, isActive: true)
            CarryCell(digit: 1, isActive: false)
        }
        HStack {
            NumberCell(digit: 3, isActive: false, isAnswer: false)
            NumberCell(digit: nil, isActive: true, isAnswer: true)
            NumberCell(digit: 7, isActive: false, isAnswer: true)
        }
    }
    .padding()
}
