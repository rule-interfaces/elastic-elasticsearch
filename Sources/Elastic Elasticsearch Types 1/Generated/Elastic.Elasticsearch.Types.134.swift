public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorConnectorScheduling: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var interval: String

        public init(enabled: Bool, interval: String) {
            self.enabled = enabled
            self.interval = interval
        }
    }
}
