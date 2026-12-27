public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.Migration.Reindex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(index: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.Reindex.Status.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.Reindex.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Migration.Reindex.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_migration/reindex"
        \.index
        "_status"
    }
}

extension ElasticElasticsearchContracts3.Migration.Reindex.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Migration.Reindex.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var startTimeMillis: Int64
        public var complete: Bool
        public var totalIndicesInDataStream: Int64
        public var totalIndicesRequiringUpgrade: Int64
        public var successes: Int64
        public var inProgress: [Elastic.Elasticsearch.IndicesGetMigrateReindexStatusStatusInProgress]
        public var pending: Int64
        public var errors: [Elastic.Elasticsearch.IndicesGetMigrateReindexStatusStatusError]
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var exception: String?

        public init(
            startTimeMillis: Int64,
            complete: Bool,
            totalIndicesInDataStream: Int64,
            totalIndicesRequiringUpgrade: Int64,
            successes: Int64,
            inProgress: [Elastic.Elasticsearch.IndicesGetMigrateReindexStatusStatusInProgress],
            pending: Int64,
            errors: [Elastic.Elasticsearch.IndicesGetMigrateReindexStatusStatusError],
            startTime: Elastic.Elasticsearch.DateTime? = nil,
            exception: String? = nil
        ) {
            self.startTimeMillis = startTimeMillis
            self.complete = complete
            self.totalIndicesInDataStream = totalIndicesInDataStream
            self.totalIndicesRequiringUpgrade = totalIndicesRequiringUpgrade
            self.successes = successes
            self.inProgress = inProgress
            self.pending = pending
            self.errors = errors
            self.startTime = startTime
            self.exception = exception
        }
    }
}
