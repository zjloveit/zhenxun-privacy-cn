import SwiftUI

struct UserAgreementView: View {
    var body: some View {
        ScrollView {
            Text(UserAgreementText.content)
                .font(.body)
                .padding()
        }
        .navigationTitle("用户协议")
        .navigationBarTitleDisplayMode(.inline)
    }
}

enum UserAgreementText {
    static let content = """
    更新日期：2026年6月1日

    感谢您使用「震讯」。请在使用前阅读并同意本协议。

    一、服务性质
    1. 本应用提供地震信息浏览、地图展示、基于第三方数据的本地通知与到达时间估算，属于信息工具。
    2. 本应用不是中国地震台网中心或政府部门的官方地震预警发布应用。
    3. 信息可能存在延迟、误差或缺失，不保证绝对准确，亦不构成安全承诺。

    二、用户责任
    • 不得利用本应用从事违法活动
    • 地震时应立即遵循政府与权威媒体发布的避险指引，不得仅依赖本应用

    三、知识产权
    应用界面与代码归开发者所有。地震数据权利归各数据提供方所有。

    四、免责
    因地震、通信故障、数据错误、设备故障等造成的损害，开发者在法律允许范围内不承担责任。

    五、广告
    免费版包含第三方广告。地震预警全屏界面不展示广告。

    六、变更与终止
    本协议可能更新。您可随时卸载应用终止使用。

    七、适用法律
    本协议适用中华人民共和国法律。争议由开发者所在地有管辖权的人民法院管辖。
    """
}
