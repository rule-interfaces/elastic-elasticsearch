public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts1.Cluster.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func get(
                nodeId: String,
                _ query: ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterStatsStatsResponseBase
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Stats.Nodes: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/stats/nodes"
        \.nodeId
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Stats.Nodes {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeRemotes: Bool?
        public var timeout: String?

        public init(includeRemotes: Bool? = nil, timeout: String? = nil) {
            self.includeRemotes = includeRemotes
            self.timeout = timeout
        }
    }
}
