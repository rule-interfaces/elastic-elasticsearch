public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesKeyedProcessor: Hashable, Sendable, JSON.Coded {
        public var stats: Elastic.Elasticsearch.NodesProcessor?
        public var type: String?

        public init(stats: Elastic.Elasticsearch.NodesProcessor? = nil, type: String? = nil) {
            self.stats = stats
            self.type = type
        }
    }
}
