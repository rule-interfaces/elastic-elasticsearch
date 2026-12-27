public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsInferenceAggregation: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?
        public var format: String?
        public var gapPolicy: Elastic.Elasticsearch.AggregationsInferenceAggregation.GapPolicy?
        public var inferenceConfig: Elastic.Elasticsearch.AggregationsInferenceConfigContainer?

        public init(
            modelId: String,
            bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath? = nil,
            format: String? = nil,
            gapPolicy: Elastic.Elasticsearch.AggregationsInferenceAggregation.GapPolicy? = nil,
            inferenceConfig: Elastic.Elasticsearch.AggregationsInferenceConfigContainer? = nil
        ) {
            self.modelId = modelId
            self.bucketsPath = bucketsPath
            self.format = format
            self.gapPolicy = gapPolicy
            self.inferenceConfig = inferenceConfig
        }
    }
}

extension Elastic.Elasticsearch.AggregationsInferenceAggregation.GapPolicy {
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

extension Elastic.Elasticsearch.AggregationsInferenceAggregation {
    public enum GapPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case insertZeros
        case keepValues
        case other(String)
    }
}
