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
    public struct Prepare: Prepare.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Oidc.Prepare.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oidc.Prepare.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Prepare: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Oidc.Prepare.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/oidc/prepare"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Oidc.Prepare.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Prepare {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Oidc.Prepare.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var iss: String?
        public var loginHint: String?
        public var nonce: String?
        public var realm: String?
        public var state: String?

        public init(iss: String? = nil, loginHint: String? = nil, nonce: String? = nil, realm: String? = nil, state: String? = nil) {
            self.iss = iss
            self.loginHint = loginHint
            self.nonce = nonce
            self.realm = realm
            self.state = state
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc.Prepare {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Oidc.Prepare.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var nonce: String
        public var realm: String
        public var redirect: String
        public var state: String

        public init(nonce: String, realm: String, redirect: String, state: String) {
            self.nonce = nonce
            self.realm = realm
            self.redirect = redirect
            self.state = state
        }
    }
}
