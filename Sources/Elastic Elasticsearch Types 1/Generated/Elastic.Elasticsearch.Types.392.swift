public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataReasoningCapability: Hashable, Sendable, JSON.Coded {
        public var supportedEffortLevels: [Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability.SupportedEffortLevels]
        public var defaultEffortLevel: Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability.DefaultEffortLevel?

        public init(
            supportedEffortLevels: [Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability.SupportedEffortLevels],
            defaultEffortLevel: Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability.DefaultEffortLevel? = nil
        ) {
            self.supportedEffortLevels = supportedEffortLevels
            self.defaultEffortLevel = defaultEffortLevel
        }
    }
}

extension Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability.SupportedEffortLevels {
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

extension Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability.DefaultEffortLevel {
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

extension Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability {
    public enum SupportedEffortLevels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xhigh
        case high
        case medium
        case low
        case minimal
        case none
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability {
    public enum DefaultEffortLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xhigh
        case high
        case medium
        case low
        case minimal
        case none
        case other(String)
    }
}
