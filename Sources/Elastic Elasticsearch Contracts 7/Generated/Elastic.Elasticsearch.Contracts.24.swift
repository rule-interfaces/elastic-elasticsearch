public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Service {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credential: Credential.Interface, Sendable {
        public protocol Interface {
            var token: ElasticElasticsearchContracts7.Security.Service.Credential.Token { get }
            func get(namespace: String, service: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/service"
        \.namespace
        \.service
        "credential"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var serviceAccount: String
        public var count: Int64
        public var tokens: [String: [String: JSON]]
        public var nodesCredentials: Elastic.Elasticsearch.SecurityGetServiceCredentialsNodesCredentials

        public init(serviceAccount: String, count: Int64, tokens: [String: [String: JSON]], nodesCredentials: Elastic.Elasticsearch.SecurityGetServiceCredentialsNodesCredentials) {
            self.serviceAccount = serviceAccount
            self.count = count
            self.tokens = tokens
            self.nodesCredentials = nodesCredentials
        }
    }
}
