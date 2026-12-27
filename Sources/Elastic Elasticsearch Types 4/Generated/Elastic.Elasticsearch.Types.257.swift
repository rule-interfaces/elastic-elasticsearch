public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSearchProfile: Hashable, Sendable, JSON.Coded {
        public var collector: [Elastic.Elasticsearch.SearchCollector]
        public var query: [Elastic.Elasticsearch.SearchQueryProfile]
        public var rewriteTime: Int64

        public init(collector: [Elastic.Elasticsearch.SearchCollector], query: [Elastic.Elasticsearch.SearchQueryProfile], rewriteTime: Int64) {
            self.collector = collector
            self.query = query
            self.rewriteTime = rewriteTime
        }
    }
}
