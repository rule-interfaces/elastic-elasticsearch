public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageGpuVectorIndexing: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var indexBuildCount: Int64
        public var nodesWithGpu: Int64
        public var nodes: [Elastic.Elasticsearch.XpackUsageGpuNodeStats]

        public init(available: Bool, enabled: Bool, indexBuildCount: Int64, nodesWithGpu: Int64, nodes: [Elastic.Elasticsearch.XpackUsageGpuNodeStats]) {
            self.available = available
            self.enabled = enabled
            self.indexBuildCount = indexBuildCount
            self.nodesWithGpu = nodesWithGpu
            self.nodes = nodes
        }
    }
}
