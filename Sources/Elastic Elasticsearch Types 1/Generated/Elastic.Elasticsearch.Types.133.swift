public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFilteringValidation: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var messages: [String]

        public init(ids: [String], messages: [String]) {
            self.ids = ids
            self.messages = messages
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFeatureEnabled: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
