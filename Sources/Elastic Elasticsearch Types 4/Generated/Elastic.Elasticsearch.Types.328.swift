public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesJvm: Hashable, Sendable, JSON.Coded {
        public var bufferPools: [String: Elastic.Elasticsearch.NodesNodeBufferPool]?
        public var classes: Elastic.Elasticsearch.NodesJvmClasses?
        public var gc: Elastic.Elasticsearch.NodesGarbageCollector?
        public var mem: Elastic.Elasticsearch.NodesJvmMemoryStats?
        public var threads: Elastic.Elasticsearch.NodesJvmThreads?
        public var timestamp: Int64?
        public var uptime: String?
        public var uptimeInMillis: Int64?

        public init(
            bufferPools: [String: Elastic.Elasticsearch.NodesNodeBufferPool]? = nil,
            classes: Elastic.Elasticsearch.NodesJvmClasses? = nil,
            gc: Elastic.Elasticsearch.NodesGarbageCollector? = nil,
            mem: Elastic.Elasticsearch.NodesJvmMemoryStats? = nil,
            threads: Elastic.Elasticsearch.NodesJvmThreads? = nil,
            timestamp: Int64? = nil,
            uptime: String? = nil,
            uptimeInMillis: Int64? = nil
        ) {
            self.bufferPools = bufferPools
            self.classes = classes
            self.gc = gc
            self.mem = mem
            self.threads = threads
            self.timestamp = timestamp
            self.uptime = uptime
            self.uptimeInMillis = uptimeInMillis
        }
    }
}
