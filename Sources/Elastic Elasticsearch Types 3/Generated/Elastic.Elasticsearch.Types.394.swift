public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesIoStats: Hashable, Sendable, JSON.Coded {
        public var devices: [Elastic.Elasticsearch.NodesIoStatDevice]?
        public var total: Elastic.Elasticsearch.NodesIoStatDevice?

        public init(devices: [Elastic.Elasticsearch.NodesIoStatDevice]? = nil, total: Elastic.Elasticsearch.NodesIoStatDevice? = nil) {
            self.devices = devices
            self.total = total
        }
    }
}
