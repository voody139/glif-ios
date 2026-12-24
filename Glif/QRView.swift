import SwiftUI
import UIKit
import CoreImage

enum QRCode {
    static func make(_ string: String) -> UIImage? {
        guard let filter = CIFilter(name: "CIQRCodeGenerator") else { return nil }
        filter.setValue(Data(string.utf8), forKey: "inputMessage")
        filter.setValue("M", forKey: "inputCorrectionLevel")
        guard let output = filter.outputImage else { return nil }
        let scaled = output.transformed(by: CGAffineTransform(scaleX: 10, y: 10))
        let context = CIContext()
        guard let cgImage = context.createCGImage(scaled, from: scaled.extent) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}

struct QRView: View {
    @State private var text = "https://github.com/voody139"

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if let image = QRCode.make(text) {
                    Image(uiImage: image)
                        .interpolation(.none)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 280)
                        .padding(20)
                        .background(.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                }

                TextField("Текст или ссылка", text: $text, axis: .vertical)
                    .padding(16)
                    .glassCard()

                ShareLink(item: text) {
                    Label("Поделиться", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(.borderedProminent)
                .disabled(text.isEmpty)
            }
            .padding()
        }
        .navigationTitle("QR-код")
    }
}
