public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageFeatureToggle: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageAudit: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var outputs: [String]?

        public init(enabled: Bool, outputs: [String]? = nil) {
            self.enabled = enabled
            self.outputs = outputs
        }
    }
}
