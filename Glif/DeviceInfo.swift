import SwiftUI
import UIKit

struct InfoItem: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let symbol: String
}

@MainActor
final class DeviceInfoStore: ObservableObject {
    @Published private(set) var items: [InfoItem] = []

    init() {
        UIDevice.current.isBatteryMonitoringEnabled = true
        reload()
    }

    func reload() {
        let device = UIDevice.current
        let process = ProcessInfo.processInfo
        let storage = storageInfo()

        items = [
            InfoItem(title: "Модель", value: device.model, symbol: "iphone"),
            InfoItem(title: "Идентификатор", value: machineIdentifier(), symbol: "number"),
            InfoItem(title: "Система", value: "\(device.systemName) \(device.systemVersion)", symbol: "gearshape"),
            InfoItem(title: "Батарея", value: batteryText(), symbol: "battery.75percent"),
            InfoItem(title: "Память", value: ByteCountFormatter.string(fromByteCount: Int64(process.physicalMemory), countStyle: .memory), symbol: "memorychip"),
            InfoItem(title: "Свободно", value: ByteCountFormatter.string(fromByteCount: storage.free, countStyle: .file), symbol: "internaldrive"),
            InfoItem(title: "Всего на диске", value: ByteCountFormatter.string(fromByteCount: storage.total, countStyle: .file), symbol: "externaldrive"),
            InfoItem(title: "Ядра процессора", value: "\(process.processorCount)", symbol: "cpu"),
            InfoItem(title: "Время работы", value: uptimeText(process.systemUptime), symbol: "clock"),
            InfoItem(title: "Энергосбережение", value: process.isLowPowerModeEnabled ? "Включено" : "Выключено", symbol: "leaf"),
            InfoItem(title: "Температура", value: thermalText(process.thermalState), symbol: "thermometer.medium"),
            InfoItem(title: "Язык", value: Locale.current.identifier, symbol: "globe"),
            InfoItem(title: "Часовой пояс", value: TimeZone.current.identifier, symbol: "clock.badge")
        ]
    }

    private func machineIdentifier() -> String {
        var systemInfo = utsname()
        uname(&systemInfo)
        let mirror = Mirror(reflecting: systemInfo.machine)
        return mirror.children.reduce(into: "") { result, element in
            guard let value = element.value as? Int8, value != 0 else { return }
            result.append(Character(UnicodeScalar(UInt8(value))))
        }
    }

    private func storageInfo() -> (free: Int64, total: Int64) {
        let url = URL(fileURLWithPath: NSHomeDirectory())
        let values = try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey, .volumeTotalCapacityKey])
        let free = values?.volumeAvailableCapacityForImportantUsage ?? 0
        let total = Int64(values?.volumeTotalCapacity ?? 0)
        return (free, total)
    }

    private func batteryText() -> String {
        let level = UIDevice.current.batteryLevel
        guard level >= 0 else { return "Недоступно" }
        let percent = Int((level * 100).rounded())
        switch UIDevice.current.batteryState {
        case .charging:
            return "\(percent)%, заряжается"
        case .full:
            return "\(percent)%, заряжено"
        default:
            return "\(percent)%"
        }
    }

    private func uptimeText(_ seconds: TimeInterval) -> String {
        let total = Int(seconds)
        let days = total / 86_400
        let hours = (total % 86_400) / 3_600
        let minutes = (total % 3_600) / 60
        if days > 0 {
            return "\(days) д \(hours) ч \(minutes) мин"
        }
        return "\(hours) ч \(minutes) мин"
    }

    private func thermalText(_ state: ProcessInfo.ThermalState) -> String {
        switch state {
        case .nominal: return "Норма"
        case .fair: return "Умеренно"
        case .serious: return "Высокая"
        case .critical: return "Критическая"
        @unknown default: return "Неизвестно"
        }
    }
}
