import SwiftUI

struct PasswordView: View {
    @State private var length: Double = 20
    @State private var useSymbols = true
    @State private var password = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ResultRow(title: "Пароль", value: password)

                VStack(alignment: .leading, spacing: 14) {
                    Text("Длина: \(Int(length))")
                        .font(.headline)
                    Slider(value: $length, in: 8...64, step: 1)
                    Toggle("Использовать символы", isOn: $useSymbols)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassCard()

                Button {
                    generate()
                } label: {
                    Label("Сгенерировать", systemImage: "arrow.clockwise")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding()
        }
        .navigationTitle("Пароль")
        .onAppear {
            generate()
        }
        .onChange(of: length) { _, _ in
            generate()
        }
        .onChange(of: useSymbols) { _, _ in
            generate()
        }
    }

    private func generate() {
        let letters = "abcdefghijkmnopqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789"
        let symbols = "!@#$%^&*-_=+?"
        let alphabet = Array(useSymbols ? letters + symbols : letters)
        password = String((0..<Int(length)).compactMap { _ in alphabet.randomElement() })
    }
}
