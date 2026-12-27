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
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(realmName: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Metadata.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Metadata: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Saml.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/saml/metadata"
        \.realmName
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.Metadata {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Saml.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metadata: String

        public init(metadata: String) {
            self.metadata = metadata
        }
    }
}
