public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsHoltWintersMovingAverageAggregation: Hashable, Sendable, JSON.Coded {
        public let model: Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.Model
        public var settings: Elastic.Elasticsearch.AggregationsHoltWintersModelSettings
        public var bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?
        public var format: String?
        public var gapPolicy: Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.GapPolicy?
        public var minimize: Bool?
        public var predict: Int64?
        public var window: Int64?

        public init(
            settings: Elastic.Elasticsearch.AggregationsHoltWintersModelSettings,
            bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath? = nil,
            format: String? = nil,
            gapPolicy: Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.GapPolicy? = nil,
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
            self.model = .holtWinters
        }

        private init(
            model: Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.Model,
            settings: Elastic.Elasticsearch.AggregationsHoltWintersModelSettings,
            bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?,
            format: String?,
            gapPolicy: Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.GapPolicy?,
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

extension Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.GapPolicy {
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

extension Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.Model {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation {
    public enum GapPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case insertZeros
        case keepValues
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case holtWinters = "holt_winters"
    }
}
