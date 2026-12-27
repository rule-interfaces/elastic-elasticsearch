public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBucketSortAggregation: Hashable, Sendable, JSON.Coded {
        public var from: Int64?
        public var gapPolicy: Elastic.Elasticsearch.AggregationsBucketSortAggregation.GapPolicy?
        public var size: Int64?
        public var sort: Elastic.Elasticsearch.Sort?

        public init(from: Int64? = nil, gapPolicy: Elastic.Elasticsearch.AggregationsBucketSortAggregation.GapPolicy? = nil, size: Int64? = nil, sort: Elastic.Elasticsearch.Sort? = nil) {
            self.from = from
            self.gapPolicy = gapPolicy
            self.size = size
            self.sort = sort
        }
    }
}

extension Elastic.Elasticsearch.AggregationsBucketSortAggregation.GapPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "skip": .skip
            case "insert_zeros": .insertZeros
            case "keep_values": .keepValues
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "skip"
        case .insertZeros: "insert_zeros"
        case .keepValues: "keep_values"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsBucketSortAggregation {
    public enum GapPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case insertZeros
        case keepValues
        case other(String)
    }
}
