import SwiftUI

struct LegalInfoView: View {
    var body: some View {
        List {
            Section("重要说明") {
                Label {
                    Text("本应用不是中国地震台网中心或政府部门的官方地震预警发布系统，不能替代权威发布。")
                } icon: {
                    Image(systemName: "exclamationmark.shield.fill")
                        .foregroundStyle(.orange)
                }

                Label {
                    Text("通知与倒计时基于公开数据的估算，可能存在误差，请勿作为唯一避险依据。")
                } icon: {
                    Image(systemName: "info.circle.fill")
                        .foregroundStyle(.blue)
                }
            }

            Section("数据来源") {
                LabeledContent("地震速报", value: "Wolfx API（中国地震台网信息转发）")
                LabeledContent("地震预警", value: "Wolfx API（第三方 · 非官方）")
                Link("中国地震台网", destination: URL(string: "https://www.ceic.ac.cn/")!)
                Link("Wolfx Project", destination: URL(string: "https://wolfx.jp/apidoc_zh")!)
            }

            Section("政策") {
                NavigationLink("隐私政策") {
                    PrivacyPolicyView()
                }
                NavigationLink("用户协议") {
                    UserAgreementView()
                }
            }

            Section("权限说明") {
                Text("位置信息：用于估算震中距离与波到达时间（可拒绝）")
                Text("通知：用于本地提醒（可拒绝）")
                Text("跟踪：用于广告优化（可在系统设置中关闭）")
            }
            .font(.footnote)
            .foregroundStyle(.secondary)
        }
        .navigationTitle("免责与来源")
    }
}
