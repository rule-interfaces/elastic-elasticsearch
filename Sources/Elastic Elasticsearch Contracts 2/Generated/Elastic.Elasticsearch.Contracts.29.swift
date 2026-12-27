public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteByQuery: DeleteByQuery.Interface, Sendable {
        public protocol Interface {
            func rethrottle(
                taskId: String,
                _ query: ElasticElasticsearchContracts2.DeleteByQuery.Request.RethrottleQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.DeleteByQuery: HTTP.Interface {}

extension ElasticElasticsearchContracts2.DeleteByQuery.Rethrottle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_delete_by_query"
        \.taskId
        "_rethrottle"
        HTTP.Query.form(ElasticElasticsearchContracts2.DeleteByQuery.Request.RethrottleQuery.self)
    }
}

extension ElasticElasticsearchContracts2.DeleteByQuery {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.DeleteByQuery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RethrottleQuery: Hashable, Sendable, Form.Coded {
        public var requestsPerSecond: Double

        public init(requestsPerSecond: Double) {
            self.requestsPerSecond = requestsPerSecond
        }
    }
}
