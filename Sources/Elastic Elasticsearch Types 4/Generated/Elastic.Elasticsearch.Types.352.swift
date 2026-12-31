public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesIndexingPressureMemory: Hashable, Sendable, JSON.Coded {
        public var limit: Elastic.Elasticsearch.ByteSize?
        public var limitInBytes: Int64?
        public var current: Elastic.Elasticsearch.NodesPressureMemory?
        public var total: Elastic.Elasticsearch.NodesPressureMemory?

        public init(
            limit: Elastic.Elasticsearch.ByteSize? = nil,
            limitInBytes: Int64? = nil,
            current: Elastic.Elasticsearch.NodesPressureMemory? = nil,
            total: Elastic.Elasticsearch.NodesPressureMemory? = nil
        ) {
            self.limit = limit
            self.limitInBytes = limitInBytes
            self.current = current
            self.total = total
        }
    }
}
