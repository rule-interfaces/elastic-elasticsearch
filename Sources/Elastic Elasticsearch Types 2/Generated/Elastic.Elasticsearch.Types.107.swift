public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsNormalizeAggregation: Hashable, Sendable, JSON.Coded {
        public var bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?
        public var format: String?
        public var gapPolicy: Elastic.Elasticsearch.AggregationsNormalizeAggregation.GapPolicy?
        public var method: Elastic.Elasticsearch.AggregationsNormalizeAggregation.Method?

        public init(
            bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath? = nil,
            format: String? = nil,
            gapPolicy: Elastic.Elasticsearch.AggregationsNormalizeAggregation.GapPolicy? = nil,
            method: Elastic.Elasticsearch.AggregationsNormalizeAggregation.Method? = nil
        ) {
            self.bucketsPath = bucketsPath
            self.format = format
            self.gapPolicy = gapPolicy
            self.method = method
        }
    }
}

extension Elastic.Elasticsearch.AggregationsNormalizeAggregation.GapPolicy {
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

extension Elastic.Elasticsearch.AggregationsNormalizeAggregation.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rescale_0_1": .rescale01
            case "rescale_0_100": .rescale0100
            case "percent_of_sum": .percentOfSum
            case "mean": .mean
            case "z-score": .zScore
            case "softmax": .softmax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rescale01: "rescale_0_1"
        case .rescale0100: "rescale_0_100"
        case .percentOfSum: "percent_of_sum"
        case .mean: "mean"
        case .zScore: "z-score"
        case .softmax: "softmax"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsNormalizeAggregation {
    public enum GapPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case insertZeros
        case keepValues
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsNormalizeAggregation {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rescale01
        case rescale0100
        case percentOfSum
        case mean
        case zScore
        case softmax
        case other(String)
    }
}
