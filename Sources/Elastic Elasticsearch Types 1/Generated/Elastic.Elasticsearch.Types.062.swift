public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainExplanationDetail: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var value: Double
        public var details: [Elastic.Elasticsearch.ExplainExplanationDetail]?

        public init(description: String, value: Double, details: [Elastic.Elasticsearch.ExplainExplanationDetail]? = nil) {
            self.description = description
            self.value = value
            self.details = details
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturesFeature: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String

        public init(name: String, description: String) {
            self.name = name
            self.description = description
        }
    }
}
