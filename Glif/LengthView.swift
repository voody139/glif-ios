import SwiftUI

enum LengthUnit: String, CaseIterable, Identifiable {
    case millimeter
    case centimeter
    case meter
    case kilometer
    case inch
    case foot
    case mile

    var id: String { rawValue }

    var title: String {
        switch self {
        case .millimeter: return "Миллиметры"
        case .centimeter: return "Сантиметры"
        case .meter: return "Метры"
        case .kilometer: return "Километры"
        case .inch: return "Дюймы"
        case .foot: return "Футы"
        case .mile: return "Мили"
        }
    }

    var metersPerUnit: Double {
        switch self {
        case .millimeter: return 0.001
        case .centimeter: return 0.01
        case .meter: return 1
        case .kilometer: return 1_000
        case .inch: return 0.0254
        case .foot: return 0.3048
        case .mile: return 1_609.344
        }
    }
}

struct LengthView: View {
    @State private var input = "1"
    @State private var from: LengthUnit = .meter
    @State private var to: LengthUnit = .foot

    private var result: String {
        guard let value = Double(input.replacingOccurrences(of: ",", with: ".")) else {
            return "Введите число"
        }
        let meters = value * from.metersPerUnit
        let converted = meters / to.metersPerUnit
        return converted.formatted(.number.precision(.fractionLength(0...6)))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 14) {
                    TextField("Значение", text: $input)
                        .keyboardType(.decimalPad)
                        .font(.title2.monospacedDigit())
                    Picker("Из", selection: $from) {
                        ForEach(LengthUnit.allCases) { unit in
                            Text(unit.title).tag(unit)
                        }
                    }
                    .pickerStyle(.menu)
                    Picker("В", selection: $to) {
                        ForEach(LengthUnit.allCases) { unit in
                            Text(unit.title).tag(unit)
                        }
                    }
                    .pickerStyle(.menu)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassCard()

                ResultRow(title: "Результат", value: result)
            }
            .padding()
        }
        .navigationTitle("Длины")
    }
}
