public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryTranslogStatus: Hashable, Sendable, JSON.Coded {
        public var percent: Elastic.Elasticsearch.Percentage
        public var recovered: Int64
        public var total: Int64
        public var totalOnStart: Int64
        public var totalTimeInMillis: Int64
        public var totalTime: Elastic.Elasticsearch.Duration?

        public init(percent: Elastic.Elasticsearch.Percentage, recovered: Int64, total: Int64, totalOnStart: Int64, totalTimeInMillis: Int64, totalTime: Elastic.Elasticsearch.Duration? = nil) {
            self.percent = percent
            self.recovered = recovered
            self.total = total
            self.totalOnStart = totalOnStart
            self.totalTimeInMillis = totalTimeInMillis
            self.totalTime = totalTime
        }
    }
}
