public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlShardInfo: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var successful: Int64?
        public var skipped: Int64?
        public var failed: Int64?

        public init(total: Int64, successful: Int64? = nil, skipped: Int64? = nil, failed: Int64? = nil) {
            self.total = total
            self.successful = successful
            self.skipped = skipped
            self.failed = failed
        }
    }
}
