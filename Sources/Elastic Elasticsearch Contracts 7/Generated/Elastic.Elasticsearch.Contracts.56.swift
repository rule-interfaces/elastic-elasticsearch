public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts7.Slm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts7.Slm.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Slm.Stats.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Slm.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_slm/stats"
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Slm.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Slm.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var retentionDeletionTime: Elastic.Elasticsearch.Duration
        public var retentionDeletionTimeMillis: Int64
        public var retentionFailed: Int64
        public var retentionRuns: Int64
        public var retentionTimedOut: Int64
        public var totalSnapshotsDeleted: Int64
        public var totalSnapshotDeletionFailures: Int64
        public var totalSnapshotsFailed: Int64
        public var totalSnapshotsTaken: Int64
        public var policyStats: [Elastic.Elasticsearch.SlmSnapshotPolicyStats]

        public init(
            retentionDeletionTime: Elastic.Elasticsearch.Duration,
            retentionDeletionTimeMillis: Int64,
            retentionFailed: Int64,
            retentionRuns: Int64,
            retentionTimedOut: Int64,
            totalSnapshotsDeleted: Int64,
            totalSnapshotDeletionFailures: Int64,
            totalSnapshotsFailed: Int64,
            totalSnapshotsTaken: Int64,
            policyStats: [Elastic.Elasticsearch.SlmSnapshotPolicyStats]
        ) {
            self.retentionDeletionTime = retentionDeletionTime
            self.retentionDeletionTimeMillis = retentionDeletionTimeMillis
            self.retentionFailed = retentionFailed
            self.retentionRuns = retentionRuns
            self.retentionTimedOut = retentionTimedOut
            self.totalSnapshotsDeleted = totalSnapshotsDeleted
            self.totalSnapshotDeletionFailures = totalSnapshotDeletionFailures
            self.totalSnapshotsFailed = totalSnapshotsFailed
            self.totalSnapshotsTaken = totalSnapshotsTaken
            self.policyStats = policyStats
        }
    }
}
