public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmRetention: Hashable, Sendable, JSON.Coded {
        public var expireAfter: Elastic.Elasticsearch.Duration
        public var maxCount: Int64
        public var minCount: Int64

        public init(expireAfter: Elastic.Elasticsearch.Duration, maxCount: Int64, minCount: Int64) {
            self.expireAfter = expireAfter
            self.maxCount = maxCount
            self.minCount = minCount
        }
    }
}
