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
    public struct CompleteLogout: CompleteLogout.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.RequestValues.CallAsFunction) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.CompleteLogout: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/saml/complete_logout"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Saml.CompleteLogout {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var realm: String
        public var ids: Elastic.Elasticsearch.Ids
        public var queryString: String?
        public var content: String?

        public init(realm: String, ids: Elastic.Elasticsearch.Ids, queryString: String? = nil, content: String? = nil) {
            self.realm = realm
            self.ids = ids
            self.queryString = queryString
            self.content = content
        }
    }
}
