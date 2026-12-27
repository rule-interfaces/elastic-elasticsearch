public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeStatistics: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var successful: Int64
        public var failed: Int64
        public var failures: [Elastic.Elasticsearch.ErrorCause]?

        public init(total: Int64, successful: Int64, failed: Int64, failures: [Elastic.Elasticsearch.ErrorCause]? = nil) {
            self.total = total
            self.successful = successful
            self.failed = failed
            self.failures = failures
        }
    }
}
