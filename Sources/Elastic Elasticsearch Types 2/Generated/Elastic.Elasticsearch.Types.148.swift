public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainNodeDiskUsage: Hashable, Sendable, JSON.Coded {
        public var nodeName: String
        public var leastAvailable: Elastic.Elasticsearch.ClusterAllocationExplainDiskUsage
        public var mostAvailable: Elastic.Elasticsearch.ClusterAllocationExplainDiskUsage

        public init(nodeName: String, leastAvailable: Elastic.Elasticsearch.ClusterAllocationExplainDiskUsage, mostAvailable: Elastic.Elasticsearch.ClusterAllocationExplainDiskUsage) {
            self.nodeName = nodeName
            self.leastAvailable = leastAvailable
            self.mostAvailable = mostAvailable
        }
    }
}
