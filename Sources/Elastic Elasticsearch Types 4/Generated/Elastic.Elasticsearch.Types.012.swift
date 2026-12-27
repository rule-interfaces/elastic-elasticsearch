public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatistics: Hashable, Sendable, JSON.Coded {
        public var skipped: Int64
        public var successful: Int64
        public var total: Int64
        public var running: Int64
        public var partial: Int64
        public var failed: Int64
        public var details: [String: Elastic.Elasticsearch.ClusterDetails]?

        public init(skipped: Int64, successful: Int64, total: Int64, running: Int64, partial: Int64, failed: Int64, details: [String: Elastic.Elasticsearch.ClusterDetails]? = nil) {
            self.skipped = skipped
            self.successful = successful
            self.total = total
            self.running = running
            self.partial = partial
            self.failed = failed
            self.details = details
        }
    }
}
