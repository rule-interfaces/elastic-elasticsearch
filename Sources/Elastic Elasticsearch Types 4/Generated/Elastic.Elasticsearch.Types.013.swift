public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainClusterInfo: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.ClusterAllocationExplainNodeDiskUsage]
        public var shardSizes: [String: Int64]
        public var shardPaths: [String: String]
        public var reservedSizes: [Elastic.Elasticsearch.ClusterAllocationExplainReservedSize]
        public var shardDataSetSizes: [String: String]?

        public init(
            nodes: [String: Elastic.Elasticsearch.ClusterAllocationExplainNodeDiskUsage],
            shardSizes: [String: Int64],
            shardPaths: [String: String],
            reservedSizes: [Elastic.Elasticsearch.ClusterAllocationExplainReservedSize],
            shardDataSetSizes: [String: String]? = nil
        ) {
            self.nodes = nodes
            self.shardSizes = shardSizes
            self.shardPaths = shardPaths
            self.reservedSizes = reservedSizes
            self.shardDataSetSizes = shardDataSetSizes
        }
    }
}
