public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchApplicationPutBehavioralAnalyticsAnalyticsAcknowledgeResponseBase: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var name: String

        public init(acknowledged: Bool, name: String) {
            self.acknowledged = acknowledged
            self.name = name
        }
    }
}
