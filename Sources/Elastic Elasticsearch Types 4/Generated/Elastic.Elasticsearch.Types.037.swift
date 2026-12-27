public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesMerge: Hashable, Sendable, JSON.Coded {
        public var scheduler: Elastic.Elasticsearch.IndicesMergeScheduler?

        public init(scheduler: Elastic.Elasticsearch.IndicesMergeScheduler? = nil) {
            self.scheduler = scheduler
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSearch: Hashable, Sendable, JSON.Coded {
        public var idle: Elastic.Elasticsearch.IndicesSearchIdle?
        public var slowlog: Elastic.Elasticsearch.IndicesSlowlogSettings?

        public init(idle: Elastic.Elasticsearch.IndicesSearchIdle? = nil, slowlog: Elastic.Elasticsearch.IndicesSlowlogSettings? = nil) {
            self.idle = idle
            self.slowlog = slowlog
        }
    }
}
