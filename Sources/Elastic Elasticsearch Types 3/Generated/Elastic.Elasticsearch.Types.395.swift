public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesGarbageCollector: Hashable, Sendable, JSON.Coded {
        public var collectors: [String: Elastic.Elasticsearch.NodesGarbageCollectorTotal]?

        public init(collectors: [String: Elastic.Elasticsearch.NodesGarbageCollectorTotal]? = nil) {
            self.collectors = collectors
        }
    }
}
