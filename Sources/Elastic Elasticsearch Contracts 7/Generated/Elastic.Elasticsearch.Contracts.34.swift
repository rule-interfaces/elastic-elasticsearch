public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Stats.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/stats"
    }
}

extension ElasticElasticsearchContracts7.Security.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SecurityNodeSecurityStats]

        public init(nodes: [String: Elastic.Elasticsearch.SecurityNodeSecurityStats]) {
            self.nodes = nodes
        }
    }
}
