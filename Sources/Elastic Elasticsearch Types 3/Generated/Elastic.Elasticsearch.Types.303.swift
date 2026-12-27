public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryRecoveryStartStatus: Hashable, Sendable, JSON.Coded {
        public var checkIndexTimeInMillis: Int64
        public var totalTimeInMillis: Int64
        public var checkIndexTime: Elastic.Elasticsearch.Duration?
        public var totalTime: Elastic.Elasticsearch.Duration?

        public init(checkIndexTimeInMillis: Int64, totalTimeInMillis: Int64, checkIndexTime: Elastic.Elasticsearch.Duration? = nil, totalTime: Elastic.Elasticsearch.Duration? = nil) {
            self.checkIndexTimeInMillis = checkIndexTimeInMillis
            self.totalTimeInMillis = totalTimeInMillis
            self.checkIndexTime = checkIndexTime
            self.totalTime = totalTime
        }
    }
}
