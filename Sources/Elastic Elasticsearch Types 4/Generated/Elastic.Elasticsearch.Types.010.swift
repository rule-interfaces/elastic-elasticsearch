public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardStatistics: Hashable, Sendable, JSON.Coded {
        public var failed: Int64
        public var successful: Int64
        public var total: Int64
        public var failures: [Elastic.Elasticsearch.ShardFailure]?
        public var skipped: Int64?

        public init(failed: Int64, successful: Int64, total: Int64, failures: [Elastic.Elasticsearch.ShardFailure]? = nil, skipped: Int64? = nil) {
            self.failed = failed
            self.successful = successful
            self.total = total
            self.failures = failures
            self.skipped = skipped
        }
    }
}
