public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeOperatingSystemInfo: Hashable, Sendable, JSON.Coded {
        public var arch: String
        public var availableProcessors: Int64
        public var name: String
        public var prettyName: String
        public var refreshIntervalInMillis: Int64
        public var version: String
        public var allocatedProcessors: Int64?
        public var cpu: Elastic.Elasticsearch.NodesInfoNodeInfoOSCPU?
        public var mem: Elastic.Elasticsearch.NodesInfoNodeInfoMemory?
        public var swap: Elastic.Elasticsearch.NodesInfoNodeInfoMemory?

        public init(
            arch: String,
            availableProcessors: Int64,
            name: String,
            prettyName: String,
            refreshIntervalInMillis: Int64,
            version: String,
            allocatedProcessors: Int64? = nil,
            cpu: Elastic.Elasticsearch.NodesInfoNodeInfoOSCPU? = nil,
            mem: Elastic.Elasticsearch.NodesInfoNodeInfoMemory? = nil,
            swap: Elastic.Elasticsearch.NodesInfoNodeInfoMemory? = nil
        ) {
            self.arch = arch
            self.availableProcessors = availableProcessors
            self.name = name
            self.prettyName = prettyName
            self.refreshIntervalInMillis = refreshIntervalInMillis
            self.version = version
            self.allocatedProcessors = allocatedProcessors
            self.cpu = cpu
            self.mem = mem
            self.swap = swap
        }
    }
}
