public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMonitoring: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var collectionEnabled: Bool
        public var enabledExporters: [String: Int64]

        public init(available: Bool, enabled: Bool, collectionEnabled: Bool, enabledExporters: [String: Int64]) {
            self.available = available
            self.enabled = enabled
            self.collectionEnabled = collectionEnabled
            self.enabledExporters = enabledExporters
        }
    }
}
