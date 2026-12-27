public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Sql.Async {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Async.Status.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Async.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Sql.Async.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_sql/async/status"
        \.id
    }
}

extension ElasticElasticsearchContracts7.Sql.Async.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Sql.Async.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var expirationTimeInMillis: Int64
        public var id: String
        public var isRunning: Bool
        public var isPartial: Bool
        public var startTimeInMillis: Int64
        public var completionStatus: Int64?

        public init(expirationTimeInMillis: Int64, id: String, isRunning: Bool, isPartial: Bool, startTimeInMillis: Int64, completionStatus: Int64? = nil) {
            self.expirationTimeInMillis = expirationTimeInMillis
            self.id = id
            self.isRunning = isRunning
            self.isPartial = isPartial
            self.startTimeInMillis = startTimeInMillis
            self.completionStatus = completionStatus
        }
    }
}
