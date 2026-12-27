public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataStreamLifecycleUsage: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var count: Int64?
        public var defaultRolloverUsed: Bool?
        public var dataRetention: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleRetentionStats?
        public var effectiveRetention: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleEffectiveRetentionStats?
        public var frozenAfter: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleRetentionStats?
        public var globalRetention: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleGlobalRetention?
        public var minimumLifecycleCount: Int64?

        public init(
            available: Bool,
            enabled: Bool,
            count: Int64? = nil,
            defaultRolloverUsed: Bool? = nil,
            dataRetention: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleRetentionStats? = nil,
            effectiveRetention: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleEffectiveRetentionStats? = nil,
            frozenAfter: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleRetentionStats? = nil,
            globalRetention: Elastic.Elasticsearch.XpackUsageDataStreamLifecycleGlobalRetention? = nil,
            minimumLifecycleCount: Int64? = nil
        ) {
            self.available = available
            self.enabled = enabled
            self.count = count
            self.defaultRolloverUsed = defaultRolloverUsed
            self.dataRetention = dataRetention
            self.effectiveRetention = effectiveRetention
            self.frozenAfter = frozenAfter
            self.globalRetention = globalRetention
            self.minimumLifecycleCount = minimumLifecycleCount
        }
    }
}
