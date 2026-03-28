import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                // Cheerful background gradient
                LinearGradient(
                    colors: [
                        Color(red: 0.75, green: 0.90, blue: 1.0),
                        Color(red: 1.0, green: 0.95, blue: 0.70)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 40) {
                    Spacer()

                    // App title area
                    VStack(spacing: 8) {
                        Text("🧮")
                            .font(.system(size: 80))

                        Text("Lär dig matte!")
                            .font(.system(size: 38, weight: .black, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.blue, Color.purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )

                        Text("Välj vad du vill öva på")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundStyle(Color.secondary)
                    }

                    Spacer()

                    // Menu buttons
                    VStack(spacing: 16) {
                        NavigationLink(destination: AdditionView()) {
                            HomeMenuButton(
                                title: "Addition",
                                subtitle: "Lär dig lägga ihop tal",
                                symbol: "+",
                                color: Color.orange
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())

                        NavigationLink(destination: MultiplicationView()) {
                            HomeMenuButton(
                                title: "Multiplikation",
                                subtitle: "Lär dig multiplicera tal",
                                symbol: "×",
                                color: Color.purple
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())
                    }
                    .padding(.horizontal, 24)

                    Spacer()

                    Text("MatteLäraren")
                        .font(.system(size: 14, weight: .light, design: .rounded))
                        .foregroundStyle(Color.secondary.opacity(0.6))
                }
                .padding(.vertical, 20)
            }
            .navigationBarHidden(true)
        }
    }
}

struct HomeMenuButton: View {
    let title: String
    let subtitle: String
    let symbol: String
    let color: Color

    var body: some View {
        HStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.2))
                    .frame(width: 64, height: 64)
                Text(symbol)
                    .font(.system(size: 36, weight: .black, design: .rounded))
                    .foregroundStyle(color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.primary)
                Text(subtitle)
                    .font(.system(size: 15, weight: .regular, design: .rounded))
                    .foregroundStyle(Color.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(color.opacity(0.7))
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color.white.opacity(0.88))
                .shadow(color: color.opacity(0.18), radius: 10, y: 4)
        )
    }
}

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.easeInOut(duration: 0.12), value: configuration.isPressed)
    }
}

#Preview {
    HomeView()
}
