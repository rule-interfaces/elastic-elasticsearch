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
    public struct Prepare: Prepare.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Saml.Prepare.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Prepare.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Prepare: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Saml.Prepare.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/saml/prepare"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Saml.Prepare.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Prepare {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Prepare.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acs: String?
        public var realm: String?
        public var relayState: String?

        public init(acs: String? = nil, realm: String? = nil, relayState: String? = nil) {
            self.acs = acs
            self.realm = realm
            self.relayState = relayState
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Prepare {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Prepare.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var realm: String
        public var redirect: String

        public init(id: String, realm: String, redirect: String) {
            self.id = id
            self.realm = realm
            self.redirect = redirect
        }
    }
}
