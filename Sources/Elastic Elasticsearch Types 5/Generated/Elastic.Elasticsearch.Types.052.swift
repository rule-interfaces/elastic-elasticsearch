public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMedianAbsoluteDeviationAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var format: String?
        public var compression: Double?
        public var executionHint: Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregation.ExecutionHint?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            format: String? = nil,
            compression: Double? = nil,
            executionHint: Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregation.ExecutionHint? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.format = format
            self.compression = compression
            self.executionHint = executionHint
        }
    }
}

extension Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregation.ExecutionHint {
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

extension Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregation {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case highAccuracy
        case other(String)
    }
}
