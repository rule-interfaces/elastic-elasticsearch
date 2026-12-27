public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRetentionLease: Hashable, Sendable, JSON.Coded {
        public var period: Elastic.Elasticsearch.Duration

        public init(period: Elastic.Elasticsearch.Duration) {
            self.period = period
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesMergeScheduler: Hashable, Sendable, JSON.Coded {
        public var maxThreadCount: Elastic.Elasticsearch.Stringifiedinteger?
        public var maxMergeCount: Elastic.Elasticsearch.Stringifiedinteger?

        public init(maxThreadCount: Elastic.Elasticsearch.Stringifiedinteger? = nil, maxMergeCount: Elastic.Elasticsearch.Stringifiedinteger? = nil) {
            self.maxThreadCount = maxThreadCount
            self.maxMergeCount = maxMergeCount
        }
    }
}
