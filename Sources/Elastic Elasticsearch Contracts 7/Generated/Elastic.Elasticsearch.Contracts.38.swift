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
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Oidc.Logout.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oidc.Logout.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Logout: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Oidc.Logout.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/oidc/logout"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Oidc.Logout.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Logout {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Oidc.Logout.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var refreshToken: String?

        public init(token: String, refreshToken: String? = nil) {
            self.token = token
            self.refreshToken = refreshToken
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Logout {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Oidc.Logout.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var redirect: String

        public init(redirect: String) {
            self.redirect = redirect
        }
    }
}
