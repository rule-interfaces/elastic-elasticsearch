public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesProcess: Hashable, Sendable, JSON.Coded {
        public var cpu: Elastic.Elasticsearch.NodesCpu?
        public var mem: Elastic.Elasticsearch.NodesMemoryStats?
        public var openFileDescriptors: Int64?
        public var maxFileDescriptors: Int64?
        public var timestamp: Int64?

        public init(
            cpu: Elastic.Elasticsearch.NodesCpu? = nil,
            mem: Elastic.Elasticsearch.NodesMemoryStats? = nil,
            openFileDescriptors: Int64? = nil,
            maxFileDescriptors: Int64? = nil,
            timestamp: Int64? = nil
        ) {
            self.cpu = cpu
            self.mem = mem
            self.openFileDescriptors = openFileDescriptors
            self.maxFileDescriptors = maxFileDescriptors
            self.timestamp = timestamp
        }
    }
}
