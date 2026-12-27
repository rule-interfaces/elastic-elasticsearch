import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsearchMultiSearchResult: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var responses: [Elastic.Elasticsearch.MsearchResponseItem]

        public init(took: Int64, responses: [Elastic.Elasticsearch.MsearchResponseItem]) {
            self.took = took
            self.responses = responses
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesStatsResponseBase: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.NodesStats]
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics?
        public var clusterName: String?

        public init(nodes: [String: Elastic.Elasticsearch.NodesStats], nodes2: Elastic.Elasticsearch.NodeStatistics? = nil, clusterName: String? = nil) {
            self.nodes = nodes
            self.nodes2 = nodes2
            self.clusterName = clusterName
        }
    }
}
