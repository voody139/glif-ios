import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            Tab("Устройство", systemImage: "iphone") {
                DeviceView()
            }
            Tab("Утилиты", systemImage: "square.grid.2x2") {
                ToolsView()
            }
            Tab("О приложении", systemImage: "info.circle") {
                AboutView()
            }
        }
    }
}
