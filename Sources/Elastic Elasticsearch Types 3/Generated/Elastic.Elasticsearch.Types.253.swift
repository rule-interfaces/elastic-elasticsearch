public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherStatsWatchRecordQueuedStats: Hashable, Sendable, JSON.Coded {
        public var executionTime: Elastic.Elasticsearch.DateTime

        public init(executionTime: Elastic.Elasticsearch.DateTime) {
            self.executionTime = executionTime
        }
    }
}
