public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsSimpleMovingAverageAggregation: Hashable, Sendable, JSON.Coded {
        public let model: Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.Model
        public var settings: JSON
        public var bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?
        public var format: String?
        public var gapPolicy: Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.GapPolicy?
        public var minimize: Bool?
        public var predict: Int64?
        public var window: Int64?

        public init(
            settings: JSON,
            bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath? = nil,
            format: String? = nil,
            gapPolicy: Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.GapPolicy? = nil,
            minimize: Bool? = nil,
            predict: Int64? = nil,
            window: Int64? = nil
        ) {
            self.settings = settings
            self.bucketsPath = bucketsPath
            self.format = format
            self.gapPolicy = gapPolicy
            self.minimize = minimize
            self.predict = predict
            self.window = window
            self.model = .simple
        }

        private init(
            model: Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.Model,
            settings: JSON,
            bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?,
            format: String?,
            gapPolicy: Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.GapPolicy?,
            minimize: Bool?,
            predict: Int64?,
            window: Int64?
        ) {
            self.model = model
            self.settings = settings
            self.bucketsPath = bucketsPath
            self.format = format
            self.gapPolicy = gapPolicy
            self.minimize = minimize
            self.predict = predict
            self.window = window
        }
    }
}

extension Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.GapPolicy {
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

extension Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.Model {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation {
    public enum GapPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case insertZeros
        case keepValues
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case simple
    }
}
