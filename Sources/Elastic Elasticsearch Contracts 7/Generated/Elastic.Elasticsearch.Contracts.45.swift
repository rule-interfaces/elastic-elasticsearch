public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Saml.Authenticate.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Authenticate.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Authenticate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Saml.Authenticate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/saml/authenticate"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Saml.Authenticate.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Authenticate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Authenticate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var ids: Elastic.Elasticsearch.Ids
        public var realm: String?

        public init(content: String, ids: Elastic.Elasticsearch.Ids, realm: String? = nil) {
            self.content = content
            self.ids = ids
            self.realm = realm
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Authenticate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Authenticate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var username: String
        public var expiresIn: Int64
        public var refreshToken: String
        public var realm: String
        public var inResponseTo: String?

        public init(accessToken: String, username: String, expiresIn: Int64, refreshToken: String, realm: String, inResponseTo: String? = nil) {
            self.accessToken = accessToken
            self.username = username
            self.expiresIn = expiresIn
            self.refreshToken = refreshToken
            self.realm = realm
            self.inResponseTo = inResponseTo
        }
    }
}
