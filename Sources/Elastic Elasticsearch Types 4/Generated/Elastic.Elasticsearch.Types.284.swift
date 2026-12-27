public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSlowlogTresholds: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.IndicesSlowlogTresholdLevels?
        public var fetch: Elastic.Elasticsearch.IndicesSlowlogTresholdLevels?

        public init(query: Elastic.Elasticsearch.IndicesSlowlogTresholdLevels? = nil, fetch: Elastic.Elasticsearch.IndicesSlowlogTresholdLevels? = nil) {
            self.query = query
            self.fetch = fetch
        }
    }
}
