public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupFieldMetric: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var metrics: [Elastic.Elasticsearch.RollupFieldMetric.Metrics]

        public init(field: String, metrics: [Elastic.Elasticsearch.RollupFieldMetric.Metrics]) {
            self.field = field
            self.metrics = metrics
        }
    }
}

extension Elastic.Elasticsearch.RollupFieldMetric.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "avg": .avg
            case "value_count": .valueCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .max: "max"
        case .sum: "sum"
        case .avg: "avg"
        case .valueCount: "value_count"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.RollupFieldMetric {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case sum
        case avg
        case valueCount
        case other(String)
    }
}
