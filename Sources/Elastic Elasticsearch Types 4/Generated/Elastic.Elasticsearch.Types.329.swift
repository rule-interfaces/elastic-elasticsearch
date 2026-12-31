public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesOperatingSystem: Hashable, Sendable, JSON.Coded {
        public var cpu: Elastic.Elasticsearch.NodesCpu?
        public var mem: Elastic.Elasticsearch.NodesExtendedMemoryStats?
        public var swap: Elastic.Elasticsearch.NodesMemoryStats?
        public var cgroup: Elastic.Elasticsearch.NodesCgroup?
        public var timestamp: Int64?

        @inline(never)
        public init(
            cpu: Elastic.Elasticsearch.NodesCpu? = nil,
            mem: Elastic.Elasticsearch.NodesExtendedMemoryStats? = nil,
            swap: Elastic.Elasticsearch.NodesMemoryStats? = nil,
            cgroup: Elastic.Elasticsearch.NodesCgroup? = nil,
            timestamp: Int64? = nil
        ) {
            self.cpu = cpu
            self.mem = mem
            self.swap = swap
            self.cgroup = cgroup
            self.timestamp = timestamp
        }
    }
}
