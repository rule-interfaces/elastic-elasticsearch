public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryStats: Hashable, Sendable, JSON.Coded {
        public var currentAsSource: Int64
        public var currentAsTarget: Int64
        public var throttleTimeInMillis: Int64
        public var currentAsSourceQueued: Int64?
        public var currentAsTargetQueued: Int64?
        public var currentFromStore: Int64?
        public var currentFromStoreQueued: Int64?
        public var throttleTime: Elastic.Elasticsearch.Duration?

        public init(
            currentAsSource: Int64,
            currentAsTarget: Int64,
            throttleTimeInMillis: Int64,
            currentAsSourceQueued: Int64? = nil,
            currentAsTargetQueued: Int64? = nil,
            currentFromStore: Int64? = nil,
            currentFromStoreQueued: Int64? = nil,
            throttleTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.currentAsSource = currentAsSource
            self.currentAsTarget = currentAsTarget
            self.throttleTimeInMillis = throttleTimeInMillis
            self.currentAsSourceQueued = currentAsSourceQueued
            self.currentAsTargetQueued = currentAsTargetQueued
            self.currentFromStore = currentFromStore
            self.currentFromStoreQueued = currentFromStoreQueued
            self.throttleTime = throttleTime
        }
    }
}
