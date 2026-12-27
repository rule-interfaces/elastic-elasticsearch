public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorCustomScheduling: Hashable, Sendable, JSON.Coded {
        public var configurationOverrides: Elastic.Elasticsearch.ConnectorCustomSchedulingConfigurationOverrides
        public var enabled: Bool
        public var interval: String
        public var name: String
        public var lastSynced: Elastic.Elasticsearch.DateTime?

        public init(
            configurationOverrides: Elastic.Elasticsearch.ConnectorCustomSchedulingConfigurationOverrides,
            enabled: Bool,
            interval: String,
            name: String,
            lastSynced: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.configurationOverrides = configurationOverrides
            self.enabled = enabled
            self.interval = interval
            self.name = name
            self.lastSynced = lastSynced
        }
    }
}
