import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesUsageResponseBase: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var nodes: [String: Elastic.Elasticsearch.NodesUsageNodeUsage]
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics?

        public init(clusterName: String, nodes: [String: Elastic.Elasticsearch.NodesUsageNodeUsage], nodes2: Elastic.Elasticsearch.NodeStatistics? = nil) {
            self.clusterName = clusterName
            self.nodes = nodes
            self.nodes2 = nodes2
        }
    }
}
