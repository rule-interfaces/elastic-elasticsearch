public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: Elastic.Elasticsearch.InferenceImageUrl.Detail?

        public init(url: String, detail: Elastic.Elasticsearch.InferenceImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}

extension Elastic.Elasticsearch.InferenceImageUrl.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
