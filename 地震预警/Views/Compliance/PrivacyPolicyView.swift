import SwiftUI

struct PrivacyPolicyView: View {
    var body: some View {
        ScrollView {
            Text(PrivacyPolicyText.content)
                .font(.body)
                .padding()
        }
        .navigationTitle("隐私政策")
        .navigationBarTitleDisplayMode(.inline)
    }
}

enum PrivacyPolicyText {
    static let content = """
    更新日期：2026年6月1日
    生效日期：2026年6月1日

    「震讯」（以下简称「本应用」）提供地震信息展示与本地通知服务。我们重视您的个人信息保护，请在使用前阅读本政策。

    一、我们收集的信息
    1. 位置信息（可选）：经您授权后，用于估算震中距离与地震波到达时间。您可在系统设置中随时关闭。
    2. 设备与广告标识符：为展示广告、改善服务质量，可能使用 IDFA 等（需 App Tracking Transparency 授权）。
    3. 网络通信：为获取地震数据会连接第三方 API，不会发送姓名、住址等敏感个人信息。

    二、使用目的
    • 提供地震信息、地图与通知功能
    • 发送本地通知（经您授权）
    • 展示第三方广告（Google AdMob 等）

    三、第三方服务
    • 地震数据：Wolfx Open API（中国地震台网信息转发，非官方）
    • 广告：Google AdMob 及其合作伙伴

    四、存储与安全
    设置与通知去重等数据主要保存在您的设备本地。我们采取合理安全措施，但互联网传输存在固有风险。

    五、您的权利
    您可拒绝位置、通知与跟踪权限。卸载应用将清除本地数据。

    六、未成年人
    未成年人请在监护人同意下使用。

    七、政策变更
    我们可能更新本政策并在应用内告知。重大变更可能需您重新同意。

    八、联系我们
    请通过 App Store 开发者联系方式与我们联系。

    九、免责声明
    本应用不是政府官方地震预警发布平台。遇地震请优先遵循应急管理部门与权威媒体指引。
    """
}
