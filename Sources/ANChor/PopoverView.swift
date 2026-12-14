import SwiftUI

private enum PopoverMetrics {
    static let width: CGFloat = 280
    static let edge: CGFloat = 14
    static let gap: CGFloat = 12
}

/// Compact menu-bar panel: noise modes + noise level only.
struct PopoverView: View {
    @ObservedObject var model: AppModel
    var onMode: (NoiseMode) -> Void
    var onOff: () -> Void
    var onCNC: (UInt8) -> Void
    var onOpenSettings: () -> Void
    var onQuit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: PopoverMetrics.gap) {
            header

            if !model.isConnected {
                disconnectedCard
            } else {
                NoiseControlPicker(model: model, compact: true, onMode: onMode, onOff: onOff)
                NoiseLevelSlider(model: model, onCNC: onCNC, paddedCard: true)
            }

            Divider().opacity(0.3)

            HStack {
                Button("Settings…") { onOpenSettings() }
                    .buttonStyle(.plain)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.secondary)
                Spacer()
                Button("Quit") { onQuit() }
                    .buttonStyle(.plain)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 2)
        }
        .padding(PopoverMetrics.edge)
        .frame(width: PopoverMetrics.width)
        .background(.regularMaterial)
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: model.isConnected ? "headphones" : "headphones.slash")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(model.isConnected ? Color.primary : Color.secondary)
                .frame(width: 28, height: 28, alignment: .top)

            VStack(alignment: .leading, spacing: 2) {
                Text(model.deviceName)
                    .font(.system(size: 13, weight: .semibold))
                    .lineLimit(1)
                Text(statusSubtitle)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 8)

            if model.isConnected && model.effectiveBattery >= 0 {
                HStack(spacing: 4) {
                    Text("\(model.effectiveBattery)%")
                        .font(.system(size: 12, weight: .medium))
                        .monospacedDigit()
                    Image(systemName: batterySymbol(model.effectiveBattery))
                        .font(.system(size: 14))
                        .symbolRenderingMode(.hierarchical)
                }
                .foregroundStyle(.secondary)
            }
        }
    }

    private var statusSubtitle: String {
        if model.isConnecting { return "Connecting…" }
        if !model.isConnected { return "Not Connected" }
        return model.listeningLabel
    }

    private var disconnectedCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Control channel disconnected. Music can still play — tap Settings → Reconnect, or reconnect Bluetooth.")
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Open Settings…") { onOpenSettings() }
                .buttonStyle(.borderedProminent)
                .controlSize(.small)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .lgCard()
    }

    private func batterySymbol(_ p: Int) -> String {
        switch p {
        case ..<13: return "battery.0"
        case ..<38: return "battery.25"
        case ..<63: return "battery.50"
        case ..<88: return "battery.75"
        default: return "battery.100"
        }
    }
}
