public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingsUnassignedNodeLeft: Hashable, Sendable, JSON.Coded {
        public var delayedTimeout: Elastic.Elasticsearch.Duration?

        public init(delayedTimeout: Elastic.Elasticsearch.Duration? = nil) {
            self.delayedTimeout = delayedTimeout
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingsLifecycleStep: Hashable, Sendable, JSON.Coded {
        public var waitTimeThreshold: Elastic.Elasticsearch.Duration?

        public init(waitTimeThreshold: Elastic.Elasticsearch.Duration? = nil) {
            self.waitTimeThreshold = waitTimeThreshold
        }
    }
}
