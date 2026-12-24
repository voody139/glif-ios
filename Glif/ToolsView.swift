import SwiftUI

enum Tool: String, CaseIterable, Identifiable, Hashable {
    case qr
    case text
    case password
    case length

    var id: String { rawValue }

    var title: String {
        switch self {
        case .qr: return "QR-код"
        case .text: return "Текст"
        case .password: return "Пароль"
        case .length: return "Длины"
        }
    }

    var subtitle: String {
        switch self {
        case .qr: return "Создать код из текста или ссылки"
        case .text: return "Base64, SHA-256 и подсчёт"
        case .password: return "Случайный надёжный пароль"
        case .length: return "Перевод между единицами"
        }
    }

    var symbol: String {
        switch self {
        case .qr: return "qrcode"
        case .text: return "textformat"
        case .password: return "key.fill"
        case .length: return "ruler"
        }
    }

    @ViewBuilder
    var destination: some View {
        switch self {
        case .qr: QRView()
        case .text: TextToolsView()
        case .password: PasswordView()
        case .length: LengthView()
        }
    }
}

struct ToolsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                    ForEach(Tool.allCases) { tool in
                        NavigationLink(value: tool) {
                            ToolTile(tool: tool)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("Утилиты")
            .navigationDestination(for: Tool.self) { tool in
                tool.destination
            }
        }
    }
}

struct ToolTile: View {
    let tool: Tool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: tool.symbol)
                .font(.title)
                .foregroundStyle(.tint)
            Spacer(minLength: 0)
            Text(tool.title)
                .font(.headline)
                .foregroundStyle(.primary)
            Text(tool.subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.leading)
        }
        .frame(maxWidth: .infinity, minHeight: 150, alignment: .topLeading)
        .padding(16)
        .glassCard()
    }
}
