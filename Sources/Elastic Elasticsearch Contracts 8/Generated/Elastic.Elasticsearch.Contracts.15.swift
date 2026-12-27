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
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateByQuery: UpdateByQuery.Interface, Sendable {
        public protocol Interface {
            func rethrottle(
                taskId: String,
                _ query: ElasticElasticsearchContracts8.UpdateByQuery.Request.RethrottleQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.UpdateByQuery.Reply.Rethrottle
        }
    }
}

extension ElasticElasticsearchContracts8.UpdateByQuery: HTTP.Interface {}

extension ElasticElasticsearchContracts8.UpdateByQuery.Rethrottle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_update_by_query"
        \.taskId
        "_rethrottle"
        HTTP.Query.form(ElasticElasticsearchContracts8.UpdateByQuery.Request.RethrottleQuery.self)
    }
}

extension ElasticElasticsearchContracts8.UpdateByQuery {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.UpdateByQuery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RethrottleQuery: Hashable, Sendable, Form.Coded {
        public var requestsPerSecond: Double

        public init(requestsPerSecond: Double) {
            self.requestsPerSecond = requestsPerSecond
        }
    }
}

extension ElasticElasticsearchContracts8.UpdateByQuery {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.UpdateByQuery.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rethrottle: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.UpdateByQueryRethrottleUpdateByQueryRethrottleNode]

        public init(nodes: [String: Elastic.Elasticsearch.UpdateByQueryRethrottleUpdateByQueryRethrottleNode]) {
            self.nodes = nodes
        }
    }
}
