import Foundation

/// Wolfx Open API — 中国地震台网（CENC）数据
/// https://wolfx.jp/apidoc_zh
enum WolfxEndpoints {
    static let cencEEW = URL(string: "https://api.wolfx.jp/cenc_eew.json")!
    static let cencEQList = URL(string: "https://api.wolfx.jp/cenc_eqlist.json")!
    static let cencEEWWebSocket = URL(string: "wss://ws-api.wolfx.jp/cenc_eew")!
}

struct WolfxCENCEEWResponse: Decodable {
    let id: String?
    let eventID: String?
    let reportTime: String?
    let reportNum: Int?
    let originTime: String?
    let hypoCenter: String?
    let latitude: Double?
    let longitude: Double?
    let magnitude: Double?
    let depth: Double?
    let maxIntensity: Double?

    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case eventID = "EventID"
        case reportTime = "ReportTime"
        case reportNum = "ReportNum"
        case originTime = "OriginTime"
        case hypoCenter = "HypoCenter"
        case latitude = "Latitude"
        case longitude = "Longitude"
        case magnitude = "Magnitude"
        case depth = "Depth"
        case maxIntensity = "MaxIntensity"
    }

    func toEarlyWarning(fallbackID: String = UUID().uuidString) -> EarlyWarning? {
        guard
            let latitude,
            let longitude,
            let magnitude,
            let originTimeString = originTime,
            let origin = DateParser.china.parse(originTimeString)
        else { return nil }

        let report = reportTime.flatMap { DateParser.china.parse($0) } ?? .now
        let intensityLabel = maxIntensity.map { formatIntensity($0) }

        return EarlyWarning(
            id: id ?? eventID ?? fallbackID,
            eventID: eventID ?? id ?? fallbackID,
            reportNum: reportNum ?? 1,
            magnitude: magnitude,
            latitude: latitude,
            longitude: longitude,
            depth: depth,
            hypocenter: hypoCenter ?? "震中未知",
            originTime: origin,
            reportTime: report,
            maxIntensity: maxIntensity,
            maxIntensityLabel: intensityLabel
        )
    }

    private func formatIntensity(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.0f", value)
        }
        return String(format: "%.1f", value)
    }
}

enum CENCEQListParser {
    static func parse(data: Data) -> [EarthquakeEvent] {
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return []
        }

        return json.keys
            .compactMap { key -> Int? in
                if key.hasPrefix("No"), let number = Int(key.dropFirst(2)) { return number }
                return nil
            }
            .sorted()
            .compactMap { index in
                guard let item = json["No\(index)"] as? [String: Any] else { return nil }
                return parseEvent(index: index, item: item)
            }
    }

    private static func parseEvent(index: Int, item: [String: Any]) -> EarthquakeEvent? {
        guard
            let magnitudeString = item["magnitude"] as? String,
            let magnitude = Double(magnitudeString),
            let latitudeString = item["latitude"] as? String,
            let latitude = Double(latitudeString),
            let longitudeString = item["longitude"] as? String,
            let longitude = Double(longitudeString)
        else { return nil }

        let timeString = (item["time"] as? String) ?? (item["ReportTime"] as? String)
        guard let timeString, let originTime = DateParser.china.parse(timeString) else { return nil }

        let depth = parseDepth(item["depth"] as? String ?? "0")
        let location = item["location"] as? String ?? "震中未知"
        let intensity = item["intensity"] as? String
        let typeRaw = item["type"] as? String ?? "reviewed"
        let reportType: EarthquakeEvent.ReportType = typeRaw == "automatic" ? .automatic : .reviewed
        let eventID = item["EventID"] as? String ?? "cenc-\(index)-\(timeString)"

        return EarthquakeEvent(
            id: eventID,
            magnitude: magnitude,
            latitude: latitude,
            longitude: longitude,
            depth: depth,
            locationName: location,
            originTime: originTime,
            reportType: reportType,
            maxIntensity: intensity
        )
    }

    private static func parseDepth(_ raw: String) -> Double {
        let cleaned = raw
            .replacingOccurrences(of: "km", with: "", options: .caseInsensitive)
            .trimmingCharacters(in: .whitespaces)
        return Double(cleaned) ?? 0
    }
}

enum DateParser {
    case china

    private static let formatters: [DateFormatter] = {
        let patterns = [
            "yyyy-MM-dd HH:mm:ss",
            "yyyy/MM/dd HH:mm:ss",
            "yyyy-MM-dd HH:mm",
            "yyyy-MM-dd'T'HH:mm:ssZ"
        ]
        return patterns.map { pattern in
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "zh_CN")
            formatter.timeZone = TimeZone(identifier: "Asia/Shanghai")
            formatter.dateFormat = pattern
            return formatter
        }
    }()

    func parse(_ value: String) -> Date? {
        for formatter in Self.formatters {
            if let date = formatter.date(from: value) {
                return date
            }
        }
        return ISO8601DateFormatter().date(from: value)
    }
}

final class WolfxAPIClient {
    enum ClientError: LocalizedError {
        case invalidResponse
        case emptyPayload

        var errorDescription: String? {
            switch self {
            case .invalidResponse: return "服务器响应无效"
            case .emptyPayload: return "暂无数据"
            }
        }
    }

    func fetchLatestEarlyWarning() async throws -> EarlyWarning? {
        let (data, response) = try await URLSession.shared.data(from: WolfxEndpoints.cencEEW)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw ClientError.invalidResponse
        }

        let payload = try JSONDecoder().decode(WolfxCENCEEWResponse.self, from: data)
        return payload.toEarlyWarning()
    }

    func fetchEarthquakeList() async throws -> [EarthquakeEvent] {
        let (data, response) = try await URLSession.shared.data(from: WolfxEndpoints.cencEQList)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw ClientError.invalidResponse
        }

        return CENCEQListParser.parse(data: data)
    }
}
