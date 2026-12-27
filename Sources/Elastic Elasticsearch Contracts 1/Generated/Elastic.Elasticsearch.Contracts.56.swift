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

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var nodes: ElasticElasticsearchContracts1.Cluster.Stats.Nodes { get }
            func get(_ query: ElasticElasticsearchContracts1.Cluster.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterStatsStatsResponseBase
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/stats"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.Stats.Request {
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
