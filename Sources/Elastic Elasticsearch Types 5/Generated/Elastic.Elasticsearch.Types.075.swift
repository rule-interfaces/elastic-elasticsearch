import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslBoostingQuery: Hashable, Sendable, JSON.Coded {
        public var negativeBoost: Double
        public var negative: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var positive: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(
            negativeBoost: Double,
            negative: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            positive: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            boost: Double? = nil,
            name: String? = nil
        ) {
            self.negativeBoost = negativeBoost
            self.negative = negative
            self.positive = positive
            self.boost = boost
            self.name = name
        }
    }
}
