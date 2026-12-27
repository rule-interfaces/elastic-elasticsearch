public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMatrixStatsAggregation: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields?
        public var missing: [String: Double]?
        public var mode: Elastic.Elasticsearch.AggregationsMatrixStatsAggregation.Mode?

        public init(fields: Elastic.Elasticsearch.Fields? = nil, missing: [String: Double]? = nil, mode: Elastic.Elasticsearch.AggregationsMatrixStatsAggregation.Mode? = nil) {
            self.fields = fields
            self.missing = missing
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.AggregationsMatrixStatsAggregation.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "avg": .avg
            case "median": .median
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
        case .median: "median"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsMatrixStatsAggregation {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case sum
        case avg
        case median
        case other(String)
    }
}
