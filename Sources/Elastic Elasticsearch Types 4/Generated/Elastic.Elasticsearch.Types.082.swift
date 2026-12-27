import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesClearRepositoriesMeteringArchiveResponseBase: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var nodes: [String: Elastic.Elasticsearch.NodesRepositoryMeteringInformation]
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics?

        public init(clusterName: String, nodes: [String: Elastic.Elasticsearch.NodesRepositoryMeteringInformation], nodes2: Elastic.Elasticsearch.NodeStatistics? = nil) {
            self.clusterName = clusterName
            self.nodes = nodes
            self.nodes2 = nodes2
        }
    }
}
