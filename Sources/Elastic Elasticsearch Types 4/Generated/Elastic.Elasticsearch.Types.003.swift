public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexTaskResult: Hashable, Sendable, JSON.Coded {
        public var batches: Int64?
        public var created: Int64?
        public var deleted: Int64?
        public var failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]?
        public var noops: Int64?
        public var requestsPerSecond: Double?
        public var retries: Elastic.Elasticsearch.Retries?
        public var throttledMillis: Int64?
        public var throttledUntilMillis: Int64?
        public var timedOut: Bool?
        public var took: Int64?
        public var total: Int64?
        public var updated: Int64?
        public var versionConflicts: Int64?

        public init(
            batches: Int64? = nil,
            created: Int64? = nil,
            deleted: Int64? = nil,
            failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]? = nil,
            noops: Int64? = nil,
            requestsPerSecond: Double? = nil,
            retries: Elastic.Elasticsearch.Retries? = nil,
            throttledMillis: Int64? = nil,
            throttledUntilMillis: Int64? = nil,
            timedOut: Bool? = nil,
            took: Int64? = nil,
            total: Int64? = nil,
            updated: Int64? = nil,
            versionConflicts: Int64? = nil
        ) {
            self.batches = batches
            self.created = created
            self.deleted = deleted
            self.failures = failures
            self.noops = noops
            self.requestsPerSecond = requestsPerSecond
            self.retries = retries
            self.throttledMillis = throttledMillis
            self.throttledUntilMillis = throttledUntilMillis
            self.timedOut = timedOut
            self.took = took
            self.total = total
            self.updated = updated
            self.versionConflicts = versionConflicts
        }
    }
}
