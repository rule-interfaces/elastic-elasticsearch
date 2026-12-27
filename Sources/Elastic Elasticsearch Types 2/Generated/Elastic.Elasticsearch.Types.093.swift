public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBucketKsAggregation: Hashable, Sendable, JSON.Coded {
        public var bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?
        public var alternative: [String]?
        public var fractions: [Double]?
        public var samplingMethod: String?

        public init(bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath? = nil, alternative: [String]? = nil, fractions: [Double]? = nil, samplingMethod: String? = nil) {
            self.bucketsPath = bucketsPath
            self.alternative = alternative
            self.fractions = fractions
            self.samplingMethod = samplingMethod
        }
    }
}
