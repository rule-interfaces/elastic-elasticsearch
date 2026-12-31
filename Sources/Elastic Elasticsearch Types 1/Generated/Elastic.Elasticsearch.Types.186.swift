public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTDigest: Hashable, Sendable, JSON.Coded {
        public var compression: Int64?
        public var executionHint: Elastic.Elasticsearch.AggregationsTDigest.ExecutionHint?

        public init(compression: Int64? = nil, executionHint: Elastic.Elasticsearch.AggregationsTDigest.ExecutionHint? = nil) {
            self.compression = compression
            self.executionHint = executionHint
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTDigest.ExecutionHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "high_accuracy": .highAccuracy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .highAccuracy: "high_accuracy"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTDigest {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case highAccuracy
        case other(String)
    }
}
