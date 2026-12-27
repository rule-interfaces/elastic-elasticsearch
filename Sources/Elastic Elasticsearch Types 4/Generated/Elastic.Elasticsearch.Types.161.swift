public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlClusterInfo: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var successful: Int64
        public var running: Int64
        public var skipped: Int64
        public var partial: Int64
        public var failed: Int64
        public var details: [String: Elastic.Elasticsearch.EsqlEsqlClusterDetails]

        public init(total: Int64, successful: Int64, running: Int64, skipped: Int64, partial: Int64, failed: Int64, details: [String: Elastic.Elasticsearch.EsqlEsqlClusterDetails]) {
            self.total = total
            self.successful = successful
            self.running = running
            self.skipped = skipped
            self.partial = partial
            self.failed = failed
            self.details = details
        }
    }
}
