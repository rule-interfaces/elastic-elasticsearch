public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceReasoning: Hashable, Sendable, JSON.Coded {
        public var effort: Elastic.Elasticsearch.InferenceReasoning.Effort?
        public var enabled: Bool?
        public var exclude: Bool?
        public var summary: Elastic.Elasticsearch.InferenceReasoning.Summary?

        public init(effort: Elastic.Elasticsearch.InferenceReasoning.Effort? = nil, enabled: Bool? = nil, exclude: Bool? = nil, summary: Elastic.Elasticsearch.InferenceReasoning.Summary? = nil) {
            self.effort = effort
            self.enabled = enabled
            self.exclude = exclude
            self.summary = summary
        }
    }
}

extension Elastic.Elasticsearch.InferenceReasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "xhigh": .xhigh
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "minimal": .minimal
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .xhigh: "xhigh"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .minimal: "minimal"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceReasoning.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceReasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xhigh
        case high
        case medium
        case low
        case minimal
        case none
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceReasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}
