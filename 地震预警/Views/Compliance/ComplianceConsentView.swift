import SwiftUI

/// 首次启动隐私与用户协议同意
struct ComplianceConsentView: View {
    @ObservedObject var compliance: ComplianceManager
    @State private var agreedPrivacy = false
    @State private var agreedTerms = false
    @State private var showPrivacy = false
    @State private var showTerms = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Image(systemName: "waveform.path.ecg.circle.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(.orange)
                        .frame(maxWidth: .infinity)

                    Text("欢迎使用震讯")
                        .font(.title.bold())
                        .frame(maxWidth: .infinity)

                    Text("本应用为第三方地震信息服务工具，非中国地震台网中心或政府部门的官方地震预警发布应用。数据可能存在延迟，遇地震请优先关注应急管理部门与权威媒体发布的信息。")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    VStack(alignment: .leading, spacing: 12) {
                        Toggle(isOn: $agreedPrivacy) {
                            HStack(spacing: 4) {
                                Text("我已阅读并同意")
                                Button("《隐私政策》") { showPrivacy = true }
                                    .buttonStyle(.plain)
                            }
                        }

                        Toggle(isOn: $agreedTerms) {
                            HStack(spacing: 4) {
                                Text("我已阅读并同意")
                                Button("《用户协议》") { showTerms = true }
                                    .buttonStyle(.plain)
                            }
                        }
                    }

                    Button("同意并继续") {
                        compliance.acceptAll()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(!agreedPrivacy || !agreedTerms)
                    .frame(maxWidth: .infinity)

                    Text("可在「设置 → 免责声明与数据来源」中随时查看。")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                .padding(24)
            }
            .navigationTitle("服务说明")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showPrivacy) {
                NavigationStack {
                    PrivacyPolicyView()
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("关闭") { showPrivacy = false }
                            }
                        }
                }
            }
            .sheet(isPresented: $showTerms) {
                NavigationStack {
                    UserAgreementView()
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("关闭") { showTerms = false }
                            }
                        }
                }
            }
        }
    }
}
