public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEql: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var features: Elastic.Elasticsearch.XpackUsageEqlFeatures
        public var queries: [String: Elastic.Elasticsearch.XpackUsageQuery]

        public init(available: Bool, enabled: Bool, features: Elastic.Elasticsearch.XpackUsageEqlFeatures, queries: [String: Elastic.Elasticsearch.XpackUsageQuery]) {
            self.available = available
            self.enabled = enabled
            self.features = features
            self.queries = queries
        }
    }
}
