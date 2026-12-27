public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts1.AsyncSearch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: ElasticElasticsearchContracts1.AsyncSearch.Status.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AsyncSearchStatusStatusResponseBase
        }
    }
}

extension ElasticElasticsearchContracts1.AsyncSearch.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts1.AsyncSearch.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_async_search/status"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts1.AsyncSearch.Status.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.AsyncSearch.Status {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.AsyncSearch.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var keepAlive: String?

        public init(keepAlive: String? = nil) {
            self.keepAlive = keepAlive
        }
    }
}
