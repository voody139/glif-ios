import SwiftUI
import UIKit
import CryptoKit

struct TextToolsView: View {
    @State private var input = ""

    private var base64: String {
        Data(input.utf8).base64EncodedString()
    }

    private var decodedBase64: String {
        guard let data = Data(base64Encoded: input), let text = String(data: data, encoding: .utf8) else {
            return ""
        }
        return text
    }

    private var sha256: String {
        guard !input.isEmpty else { return "" }
        return SHA256.hash(data: Data(input.utf8)).map { String(format: "%02x", $0) }.joined()
    }

    private var characterCount: String {
        input.isEmpty ? "" : String(input.count)
    }

    private var wordCount: String {
        input.isEmpty ? "" : String(input.split { $0.isWhitespace || $0.isNewline }.count)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                TextField("Введите текст", text: $input, axis: .vertical)
                    .lineLimit(3...8)
                    .padding(16)
                    .glassCard()

                ResultRow(title: "Base64", value: base64)
                ResultRow(title: "Декодирование Base64", value: decodedBase64)
                ResultRow(title: "SHA-256", value: sha256)
                ResultRow(title: "Символы", value: characterCount)
                ResultRow(title: "Слова", value: wordCount)
            }
            .padding()
        }
        .navigationTitle("Текст")
    }
}

struct ResultRow: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value.isEmpty ? "—" : value)
                .font(.system(.body, design: .monospaced))
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
            Button {
                UIPasteboard.general.string = value
            } label: {
                Label("Копировать", systemImage: "doc.on.doc")
            }
            .buttonStyle(.bordered)
            .disabled(value.isEmpty)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassCard()
    }
}
