public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Oidc.Authenticate.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oidc.Authenticate.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Authenticate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Oidc.Authenticate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/oidc/authenticate"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Oidc.Authenticate.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Authenticate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Oidc.Authenticate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var nonce: String
        public var redirectUri: String
        public var state: String
        public var realm: String?

        public init(nonce: String, redirectUri: String, state: String, realm: String? = nil) {
            self.nonce = nonce
            self.redirectUri = redirectUri
            self.state = state
            self.realm = realm
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Authenticate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Oidc.Authenticate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Int64
        public var refreshToken: String
        public var type: String

        public init(accessToken: String, expiresIn: Int64, refreshToken: String, type: String) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.refreshToken = refreshToken
            self.type = type
        }
    }
}
