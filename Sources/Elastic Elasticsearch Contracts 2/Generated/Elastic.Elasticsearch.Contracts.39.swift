public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Eql.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Eql.Search.Status.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Eql.Search.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_eql/search/status"
        \.id
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Eql.Search.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isPartial: Bool
        public var isRunning: Bool
        public var startTimeInMillis: Int64?
        public var expirationTimeInMillis: Int64?
        public var completionStatus: Int64?

        public init(id: String, isPartial: Bool, isRunning: Bool, startTimeInMillis: Int64? = nil, expirationTimeInMillis: Int64? = nil, completionStatus: Int64? = nil) {
            self.id = id
            self.isPartial = isPartial
            self.isRunning = isRunning
            self.startTimeInMillis = startTimeInMillis
            self.expirationTimeInMillis = expirationTimeInMillis
            self.completionStatus = completionStatus
        }
    }
}
