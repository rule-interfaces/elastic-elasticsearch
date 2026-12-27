public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBoxplotAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var compression: Double?
        public var executionHint: Elastic.Elasticsearch.AggregationsBoxplotAggregation.ExecutionHint?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            compression: Double? = nil,
            executionHint: Elastic.Elasticsearch.AggregationsBoxplotAggregation.ExecutionHint? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.compression = compression
            self.executionHint = executionHint
        }
    }
}

extension Elastic.Elasticsearch.AggregationsBoxplotAggregation.ExecutionHint {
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

extension Elastic.Elasticsearch.AggregationsBoxplotAggregation {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case highAccuracy
        case other(String)
    }
}
