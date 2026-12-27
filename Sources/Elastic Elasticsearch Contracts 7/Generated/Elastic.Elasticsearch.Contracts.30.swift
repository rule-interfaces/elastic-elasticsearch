public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Enroll {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kibana: Kibana.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Enroll.Kibana.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Enroll.Kibana: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Enroll.Kibana.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/enroll/kibana"
    }
}

extension ElasticElasticsearchContracts7.Security.Enroll.Kibana {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Enroll.Kibana.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var token: Elastic.Elasticsearch.SecurityEnrollKibanaToken
        public var httpCa: String

        public init(token: Elastic.Elasticsearch.SecurityEnrollKibanaToken, httpCa: String) {
            self.token = token
            self.httpCa = httpCa
        }
    }
}
