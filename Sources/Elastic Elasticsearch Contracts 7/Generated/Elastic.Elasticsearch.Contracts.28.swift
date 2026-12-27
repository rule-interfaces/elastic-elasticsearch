public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DelegatePki: DelegatePki.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.DelegatePki.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.DelegatePki.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.DelegatePki: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.DelegatePki.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/delegate_pki"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.DelegatePki.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.DelegatePki {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.DelegatePki.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var x509CertificateChain: [String]

        public init(x509CertificateChain: [String]) {
            self.x509CertificateChain = x509CertificateChain
        }
    }
}

extension ElasticElasticsearchContracts7.Security.DelegatePki {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.DelegatePki.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Int64
        public var type: String
        public var authentication: Elastic.Elasticsearch.SecurityDelegatePkiAuthentication?

        public init(accessToken: String, expiresIn: Int64, type: String, authentication: Elastic.Elasticsearch.SecurityDelegatePkiAuthentication? = nil) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.type = type
            self.authentication = authentication
        }
    }
}
