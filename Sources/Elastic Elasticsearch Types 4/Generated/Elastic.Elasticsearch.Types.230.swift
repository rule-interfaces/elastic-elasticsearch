public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsTransformStatsHealth: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.TransformGetTransformStatsTransformStatsHealth.Status
        public var issues: [Elastic.Elasticsearch.TransformGetTransformStatsTransformHealthIssue]?

        public init(status: Elastic.Elasticsearch.TransformGetTransformStatsTransformStatsHealth.Status, issues: [Elastic.Elasticsearch.TransformGetTransformStatsTransformHealthIssue]? = nil) {
            self.status = status
            self.issues = issues
        }
    }
}

extension Elastic.Elasticsearch.TransformGetTransformStatsTransformStatsHealth.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "GREEN": .green2
            case "yellow": .yellow
            case "YELLOW": .yellow2
            case "red": .red
            case "RED": .red2
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .green2: "GREEN"
        case .yellow: "yellow"
        case .yellow2: "YELLOW"
        case .red: "red"
        case .red2: "RED"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.TransformGetTransformStatsTransformStatsHealth {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case green2
        case yellow
        case yellow2
        case red
        case red2
        case unknown
        case unavailable
        case other(String)
    }
}
