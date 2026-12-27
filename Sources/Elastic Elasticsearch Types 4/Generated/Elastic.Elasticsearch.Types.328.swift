public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesFileSystem: Hashable, Sendable, JSON.Coded {
        public var data: [Elastic.Elasticsearch.NodesDataPathStats]?
        public var timestamp: Int64?
        public var total: Elastic.Elasticsearch.NodesFileSystemTotal?
        public var ioStats: Elastic.Elasticsearch.NodesIoStats?

        public init(
            data: [Elastic.Elasticsearch.NodesDataPathStats]? = nil,
            timestamp: Int64? = nil,
            total: Elastic.Elasticsearch.NodesFileSystemTotal? = nil,
            ioStats: Elastic.Elasticsearch.NodesIoStats? = nil
        ) {
            self.data = data
            self.timestamp = timestamp
            self.total = total
            self.ioStats = ioStats
        }
    }
}
