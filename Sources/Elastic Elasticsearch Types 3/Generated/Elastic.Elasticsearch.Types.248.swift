public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetNodeStatsTransformNodeStats: Hashable, Sendable, JSON.Coded {
        public var scheduler: Elastic.Elasticsearch.TransformGetNodeStatsTransformSchedulerStats

        public init(scheduler: Elastic.Elasticsearch.TransformGetNodeStatsTransformSchedulerStats) {
            self.scheduler = scheduler
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformTimeSync: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var delay: Elastic.Elasticsearch.Duration?

        public init(field: String, delay: Elastic.Elasticsearch.Duration? = nil) {
            self.field = field
            self.delay = delay
        }
    }
}
