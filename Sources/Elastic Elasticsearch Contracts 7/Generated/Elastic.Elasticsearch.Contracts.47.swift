public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invalidate: Invalidate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Saml.Invalidate.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Invalidate.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Invalidate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Saml.Invalidate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/saml/invalidate"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Saml.Invalidate.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Invalidate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Invalidate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var queryString: String
        public var acs: String?
        public var realm: String?

        public init(queryString: String, acs: String? = nil, realm: String? = nil) {
            self.queryString = queryString
            self.acs = acs
            self.realm = realm
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Invalidate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Invalidate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var invalidated: Int64
        public var realm: String
        public var redirect: String

        public init(invalidated: Int64, realm: String, redirect: String) {
            self.invalidated = invalidated
            self.realm = realm
            self.redirect = redirect
        }
    }
}
