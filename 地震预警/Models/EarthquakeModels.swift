import Foundation
import CoreLocation

/// 地震速报 / 目录事件
struct EarthquakeEvent: Identifiable, Codable, Hashable {
    let id: String
    let magnitude: Double
    let latitude: Double
    let longitude: Double
    let depth: Double
    let locationName: String
    let originTime: Date
    let reportType: ReportType
    /// 最大烈度（例如 "5"、"6"）
    let maxIntensity: String?

    enum ReportType: String, Codable {
        case automatic
        case reviewed
    }

    init(
        id: String,
        magnitude: Double,
        latitude: Double,
        longitude: Double,
        depth: Double,
        locationName: String,
        originTime: Date,
        reportType: ReportType,
        maxIntensity: String? = nil
    ) {
        self.id = id
        self.magnitude = magnitude
        self.latitude = latitude
        self.longitude = longitude
        self.depth = depth
        self.locationName = locationName
        self.originTime = originTime
        self.reportType = reportType
        self.maxIntensity = maxIntensity
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var magnitudeLabel: String {
        String(format: "%.1f", magnitude)
    }

    var depthLabel: String {
        String(format: "%.0f km", depth)
    }

    var intensityLabel: String? {
        guard let maxIntensity, !maxIntensity.isEmpty else { return nil }
        return "烈度\(maxIntensity)"
    }
}

/// 地震预警（EEW）事件
struct EarlyWarning: Identifiable, Codable, Hashable {
    let id: String
    let eventID: String
    let reportNum: Int
    let magnitude: Double
    let latitude: Double
    let longitude: Double
    let depth: Double?
    let hypocenter: String
    let originTime: Date
    let reportTime: Date
    let maxIntensity: Double?
    let maxIntensityLabel: String?

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var warningLevel: WarningLevel {
        WarningLevel.from(magnitude: magnitude, maxIntensity: maxIntensity)
    }
}

enum WarningLevel: String, CaseIterable {
    case none
    case weak
    case moderate
    case strong
    case severe

    var title: String {
        switch self {
        case .none: return "暂无信息"
        case .weak: return "轻微"
        case .moderate: return "中等"
        case .strong: return "强烈"
        case .severe: return "非常严重"
        }
    }

    var colorName: String {
        switch self {
        case .none: return "gray"
        case .weak: return "yellow"
        case .moderate: return "orange"
        case .strong: return "red"
        case .severe: return "purple"
        }
    }

    static func from(magnitude: Double, maxIntensity: Double?) -> WarningLevel {
        let intensity = maxIntensity ?? magnitudeToIntensityEstimate(magnitude)
        switch intensity {
        case ..<3: return .weak
        case 3..<5: return .moderate
        case 5..<7: return .strong
        default: return .severe
        }
    }

    /// 由震级粗略估算烈度（预警报文缺少烈度时使用）
    private static func magnitudeToIntensityEstimate(_ magnitude: Double) -> Double {
        max(1, min(12, magnitude * 1.2))
    }
}

/// 用户感知的预警状态（含倒计时）
struct ActiveWarning: Identifiable {
    let warning: EarlyWarning
    let distanceKm: Double
    let estimatedArrivalSeconds: Int
    let detectedAt: Date

    var id: String { warning.id }

    var isExpired: Bool {
        estimatedArrivalSeconds <= 0
    }
}
