public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageHealthStatistics: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var invocations: Elastic.Elasticsearch.XpackUsageInvocations

        public init(available: Bool, enabled: Bool, invocations: Elastic.Elasticsearch.XpackUsageInvocations) {
            self.available = available
            self.enabled = enabled
            self.invocations = invocations
        }
    }
}
