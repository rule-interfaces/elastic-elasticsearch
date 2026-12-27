public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceThinkingConfig: Hashable, Sendable, JSON.Coded {
        public var thinkingBudget: Int64?

        public init(thinkingBudget: Int64? = nil) {
            self.thinkingBudget = thinkingBudget
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGeoIpStatsGeoIpNodeDatabaseName: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
