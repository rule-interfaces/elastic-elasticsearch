public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryRecoveryFiles: Hashable, Sendable, JSON.Coded {
        public var percent: Elastic.Elasticsearch.Percentage
        public var recovered: Int64
        public var reused: Int64
        public var total: Int64
        public var details: [Elastic.Elasticsearch.IndicesRecoveryFileDetails]?

        public init(percent: Elastic.Elasticsearch.Percentage, recovered: Int64, reused: Int64, total: Int64, details: [Elastic.Elasticsearch.IndicesRecoveryFileDetails]? = nil) {
            self.percent = percent
            self.recovered = recovered
            self.reused = reused
            self.total = total
            self.details = details
        }
    }
}
