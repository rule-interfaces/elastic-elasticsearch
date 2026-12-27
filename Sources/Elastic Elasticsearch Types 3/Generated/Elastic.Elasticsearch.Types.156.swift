import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslRankFeatureQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var saturation: Elastic.Elasticsearch.QueryDslRankFeatureFunctionSaturation?
        public var log: Elastic.Elasticsearch.QueryDslRankFeatureFunctionLogarithm?
        public var linear: JSON?
        public var sigmoid: Elastic.Elasticsearch.QueryDslRankFeatureFunctionSigmoid?

        public init(
            field: String,
            boost: Double? = nil,
            name: String? = nil,
            saturation: Elastic.Elasticsearch.QueryDslRankFeatureFunctionSaturation? = nil,
            log: Elastic.Elasticsearch.QueryDslRankFeatureFunctionLogarithm? = nil,
            linear: JSON? = nil,
            sigmoid: Elastic.Elasticsearch.QueryDslRankFeatureFunctionSigmoid? = nil
        ) {
            self.field = field
            self.boost = boost
            self.name = name
            self.saturation = saturation
            self.log = log
            self.linear = linear
            self.sigmoid = sigmoid
        }
    }
}
