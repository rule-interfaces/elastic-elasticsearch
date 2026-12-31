public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesCgroup: Hashable, Sendable, JSON.Coded {
        public var cpuacct: Elastic.Elasticsearch.NodesCpuAcct?
        public var cpu: Elastic.Elasticsearch.NodesCgroupCpu?
        public var memory: Elastic.Elasticsearch.NodesCgroupMemory?

        public init(cpuacct: Elastic.Elasticsearch.NodesCpuAcct? = nil, cpu: Elastic.Elasticsearch.NodesCgroupCpu? = nil, memory: Elastic.Elasticsearch.NodesCgroupMemory? = nil) {
            self.cpuacct = cpuacct
            self.cpu = cpu
            self.memory = memory
        }
    }
}
