import SwiftUI

struct WarningAlertView: View {
    let activeWarning: ActiveWarning
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Image(systemName: "waveform.path.ecg")
                        .font(.title)
                    Text("地震预警")
                        .font(.title.bold())
                    Spacer()
                    Button(action: onDismiss) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                    }
                }

                Text(activeWarning.warning.hypocenter)
                    .font(.title2.bold())

                HStack(spacing: 24) {
                    metric(title: "震级", value: String(format: "M%.1f", activeWarning.warning.magnitude))
                    if let intensity = activeWarning.warning.maxIntensityLabel {
                        metric(title: "预估烈度", value: "烈度\(intensity)")
                    }
                    metric(title: "距离", value: "\(Int(activeWarning.distanceKm)) km")
                    metric(title: "预计到达", value: "\(activeWarning.estimatedArrivalSeconds)秒")
                }

                Text("基于第三方数据的估算，非政府官方发布。请确保自身安全，并关注应急管理部门与权威媒体的正式信息。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                Text("到达时间为参考值。请立即采取避险措施（如护头、远离危险物）。")
                    .font(.caption2)
                    .foregroundStyle(.secondary.opacity(0.9))
            }
            .foregroundStyle(.white)
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(alertGradient)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding()

            Spacer()
        }
        .background(Color.black.opacity(0.35).ignoresSafeArea())
    }

    private var alertGradient: LinearGradient {
        switch activeWarning.warning.warningLevel {
        case .weak, .moderate:
            return LinearGradient(colors: [.orange, .red.opacity(0.9)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .strong, .severe:
            return LinearGradient(colors: [.red, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .none:
            return LinearGradient(colors: [.gray, .gray.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    private func metric(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .opacity(0.85)
            Text(value)
                .font(.title3.bold())
        }
    }
}
