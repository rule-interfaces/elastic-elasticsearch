public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexRethrottleParentReindexStatus: Hashable, Sendable, JSON.Coded {
        public var batches: Int64
        public var deleted: Int64
        public var noops: Int64
        public var requestsPerSecond: Double
        public var retries: Elastic.Elasticsearch.Retries
        public var throttledMillis: Int64
        public var throttledUntilMillis: Int64
        public var total: Int64
        public var versionConflicts: Int64
        public var slices: [Elastic.Elasticsearch.ReindexStatus]?
        public var sliceId: Int64?
        public var created: Int64?
        public var throttled: Elastic.Elasticsearch.Duration?
        public var throttledUntil: Elastic.Elasticsearch.Duration?
        public var updated: Int64?
        public var cancelled: String?

        public init(
            batches: Int64,
            deleted: Int64,
            noops: Int64,
            requestsPerSecond: Double,
            retries: Elastic.Elasticsearch.Retries,
            throttledMillis: Int64,
            throttledUntilMillis: Int64,
            total: Int64,
            versionConflicts: Int64,
            slices: [Elastic.Elasticsearch.ReindexStatus]? = nil,
            sliceId: Int64? = nil,
            created: Int64? = nil,
            throttled: Elastic.Elasticsearch.Duration? = nil,
            throttledUntil: Elastic.Elasticsearch.Duration? = nil,
            updated: Int64? = nil,
            cancelled: String? = nil
        ) {
            self.batches = batches
            self.deleted = deleted
            self.noops = noops
            self.requestsPerSecond = requestsPerSecond
            self.retries = retries
            self.throttledMillis = throttledMillis
            self.throttledUntilMillis = throttledUntilMillis
            self.total = total
            self.versionConflicts = versionConflicts
            self.slices = slices
            self.sliceId = sliceId
            self.created = created
            self.throttled = throttled
            self.throttledUntil = throttledUntil
            self.updated = updated
            self.cancelled = cancelled
        }
    }
}
