public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRateAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var format: String?
        public var unit: String?
        public var mode: Elastic.Elasticsearch.AggregationsRateAggregation.Mode?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            format: String? = nil,
            unit: String? = nil,
            mode: Elastic.Elasticsearch.AggregationsRateAggregation.Mode? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.format = format
            self.unit = unit
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.AggregationsRateAggregation.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "value_count": .valueCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .valueCount: "value_count"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsRateAggregation {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case valueCount
        case other(String)
    }
}
