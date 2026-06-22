import AppTrackingTransparency
import Foundation

enum AdPlacement: String {
    case home
    case eventList
    case settings
}

/// 中国大陆版（震讯）AdMob 配置
///
/// 请在 AdMob 控制台为 Bundle ID `com.dizhenyujing.zhenxun` 新建 iOS 应用，
/// 创建横幅广告单元后，将下方 ID 替换为正式值（与日本版 `地震预警` 不可混用）。
enum AdConfig {
    static let adsEnabled = true

    // TODO: 替换为震讯在 AdMob 中的应用 ID（格式 ca-app-pub-XXXX~YYYY）
    private static let appID = "ca-app-pub-4080585949658920~5985491861"
    // TODO: 替换为各版位横幅单元 ID（可先共用一个单元）
    private static let bannerHome = "ca-app-pub-4080585949658920/9909944913"
    private static let bannerEventList = "ca-app-pub-4080585949658920/9909944913"
    private static let bannerSettings = "ca-app-pub-4080585949658920/9909944913"

    static var applicationID: String { appID }

    static func bannerUnitID(for placement: AdPlacement) -> String {
        switch placement {
        case .home: return bannerHome
        case .eventList: return bannerEventList
        case .settings: return bannerSettings
        }
    }

    static func requestTrackingAuthorizationIfNeeded() {
        guard adsEnabled else { return }
        guard #available(iOS 14, *) else { return }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            ATTrackingManager.requestTrackingAuthorization { _ in }
        }
    }
}
