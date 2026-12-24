import SwiftUI

struct DeviceView: View {
    @StateObject private var store = DeviceInfoStore()

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                    ForEach(store.items) { item in
                        InfoTile(item: item)
                    }
                }
                .padding()
            }
            .navigationTitle("Устройство")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        store.reload()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .refreshable {
                store.reload()
            }
            .onAppear {
                store.reload()
            }
        }
    }
}

struct InfoTile: View {
    let item: InfoItem

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: item.symbol)
                .font(.title3)
                .foregroundStyle(.tint)
            Spacer(minLength: 0)
            Text(item.title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(item.value)
                .font(.headline)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, minHeight: 116, alignment: .topLeading)
        .padding(16)
        .glassCard()
    }
}
