import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 56))
                        .foregroundStyle(.tint)
                        .padding(.top, 24)

                    Text("Глиф")
                        .font(.largeTitle.bold())

                    Text("Версия 1.0.0")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Сведения об устройстве, QR-коды, работа с текстом, генератор паролей и конвертер длин.")
                        Text("Все вычисления выполняются на устройстве. Приложение не собирает данные и не требует входа.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .glassCard()

                    Link(destination: URL(string: "https://github.com/voody139/glif-ios")!) {
                        Label("Исходный код на GitHub", systemImage: "chevron.left.forwardslash.chevron.right")
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
                .padding()
            }
            .navigationTitle("О приложении")
        }
    }
}
