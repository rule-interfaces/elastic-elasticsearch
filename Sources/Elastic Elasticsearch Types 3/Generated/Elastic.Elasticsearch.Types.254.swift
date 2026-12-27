public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataStreamLifecycleGlobalRetention: Hashable, Sendable, JSON.Coded {
        public var `default`: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleGlobalRetentionStats
        public var max: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleGlobalRetentionStats

        public init(default: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleGlobalRetentionStats, max: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleGlobalRetentionStats) {
            self.`default` = `default`
            self.max = max
        }
    }
}
