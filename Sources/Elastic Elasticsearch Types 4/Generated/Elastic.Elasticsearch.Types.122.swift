public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSlm: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var policyCount: Int64?
        public var policyStats: Elastic.Elasticsearch.SlmStatistics?

        public init(available: Bool, enabled: Bool, policyCount: Int64? = nil, policyStats: Elastic.Elasticsearch.SlmStatistics? = nil) {
            self.available = available
            self.enabled = enabled
            self.policyCount = policyCount
            self.policyStats = policyStats
        }
    }
}
