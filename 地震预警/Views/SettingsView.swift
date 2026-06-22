import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            Form {
                Section("通知设置") {
                    VStack(alignment: .leading) {
                        Text("最小震级：M\(String(format: "%.1f", viewModel.minMagnitude))")
                        Slider(value: $viewModel.minMagnitude, in: 2...7, step: 0.5)
                    }

                    VStack(alignment: .leading) {
                        Text("最大通知距离：\(Int(viewModel.maxAlertDistanceKm)) km")
                        Slider(value: $viewModel.maxAlertDistanceKm, in: 50...2000, step: 50)
                    }

                    Toggle("实时接收（WebSocket）", isOn: $viewModel.useWebSocket)
                        .onChange(of: viewModel.useWebSocket) { _, enabled in
                            if enabled {
                                viewModel.webSocketService.connect()
                            } else {
                                viewModel.webSocketService.disconnect()
                            }
                        }
                }

                Section("权限") {
                    LabeledContent("位置信息") {
                        Text(locationStatusText)
                    }
                    LabeledContent("通知") {
                        Text(viewModel.notificationService.isAuthorized ? "已允许" : "未允许")
                    }

                    Button("重新请求通知权限") {
                        Task { await viewModel.notificationService.requestAuthorization() }
                    }
                }

                Section {
                    NavigationLink("免责声明与数据来源") {
                        LegalInfoView()
                    }
                } header: {
                    Text("合规")
                } footer: {
                    Text("本应用为第三方地震信息服务工具，非中国地震台网中心或政府部门的官方地震预警发布应用。")
                        .font(.footnote)
                }

                Section {
                    BannerAdContainer(placement: .settings)
                } header: {
                    Text("广告")
                } footer: {
                    Text("预警全屏界面不展示广告。")
                        .font(.footnote)
                }
            }
            .navigationTitle("设置")
        }
    }

    private var locationStatusText: String {
        switch viewModel.locationService.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse: return "已允许"
        case .denied, .restricted: return "已拒绝"
        case .notDetermined: return "未设置"
        @unknown default: return "未知"
        }
    }
}
