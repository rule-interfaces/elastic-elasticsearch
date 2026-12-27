public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageWatcherActionTotals: Hashable, Sendable, JSON.Coded {
        public var total: Elastic.Elasticsearch.Duration
        public var totalTimeInMs: Int64

        public init(total: Elastic.Elasticsearch.Duration, totalTimeInMs: Int64) {
            self.total = total
            self.totalTimeInMs = totalTimeInMs
        }
    }
}
