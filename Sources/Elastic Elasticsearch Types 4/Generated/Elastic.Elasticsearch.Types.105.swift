public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmSnapshotLifecycle: Hashable, Sendable, JSON.Coded {
        public var modifiedDateMillis: Int64
        public var nextExecutionMillis: Int64
        public var policy: Elastic.Elasticsearch.SlmPolicy
        public var version: Int64
        public var stats: Elastic.Elasticsearch.SlmStatistics
        public var inProgress: Elastic.Elasticsearch.SlmInProgress?
        public var lastFailure: Elastic.Elasticsearch.SlmInvocation?
        public var lastSuccess: Elastic.Elasticsearch.SlmInvocation?
        public var modifiedDate: Elastic.Elasticsearch.DateTime?
        public var nextExecution: Elastic.Elasticsearch.DateTime?

        public init(
            modifiedDateMillis: Int64,
            nextExecutionMillis: Int64,
            policy: Elastic.Elasticsearch.SlmPolicy,
            version: Int64,
            stats: Elastic.Elasticsearch.SlmStatistics,
            inProgress: Elastic.Elasticsearch.SlmInProgress? = nil,
            lastFailure: Elastic.Elasticsearch.SlmInvocation? = nil,
            lastSuccess: Elastic.Elasticsearch.SlmInvocation? = nil,
            modifiedDate: Elastic.Elasticsearch.DateTime? = nil,
            nextExecution: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.modifiedDateMillis = modifiedDateMillis
            self.nextExecutionMillis = nextExecutionMillis
            self.policy = policy
            self.version = version
            self.stats = stats
            self.inProgress = inProgress
            self.lastFailure = lastFailure
            self.lastSuccess = lastSuccess
            self.modifiedDate = modifiedDate
            self.nextExecution = nextExecution
        }
    }
}
