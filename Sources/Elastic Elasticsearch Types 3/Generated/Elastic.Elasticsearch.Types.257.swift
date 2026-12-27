public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEsqlLoggingConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var user: Bool
        public var thresholds: [String: Elastic.Elasticsearch.Duration]?

        public init(enabled: Bool, user: Bool, thresholds: [String: Elastic.Elasticsearch.Duration]? = nil) {
            self.enabled = enabled
            self.user = user
            self.thresholds = thresholds
        }
    }
}
