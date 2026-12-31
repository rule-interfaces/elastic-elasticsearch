public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlFeatureExtractor: Hashable, Sendable, JSON.Coded {
        public var featureName: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var defaultScore: Double?

        public init(featureName: String, query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>, defaultScore: Double? = nil) {
            self.featureName = featureName
            self.query = query
            self.defaultScore = defaultScore
        }
    }
}
