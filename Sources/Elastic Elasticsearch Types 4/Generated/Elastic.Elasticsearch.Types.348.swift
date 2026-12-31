public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDfsKnnProfile: Hashable, Sendable, JSON.Coded {
        public var query: [Elastic.Elasticsearch.SearchKnnQueryProfileResult]
        public var rewriteTime: Int64
        public var collector: [Elastic.Elasticsearch.SearchKnnCollectorResult]
        public var vectorOperationsCount: Int64?

        public init(query: [Elastic.Elasticsearch.SearchKnnQueryProfileResult], rewriteTime: Int64, collector: [Elastic.Elasticsearch.SearchKnnCollectorResult], vectorOperationsCount: Int64? = nil) {
            self.query = query
            self.rewriteTime = rewriteTime
            self.collector = collector
            self.vectorOperationsCount = vectorOperationsCount
        }
    }
}
