public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageQueryLoggingConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var user: Bool
        public var system: Bool
        public var threshold: Elastic.Elasticsearch.Duration?

        public init(enabled: Bool, user: Bool, system: Bool, threshold: Elastic.Elasticsearch.Duration? = nil) {
            self.enabled = enabled
            self.user = user
            self.system = system
            self.threshold = threshold
        }
    }
}
