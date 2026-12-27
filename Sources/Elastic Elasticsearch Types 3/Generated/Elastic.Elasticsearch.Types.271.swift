public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainExplanation: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var details: [Elastic.Elasticsearch.ExplainExplanationDetail]
        public var value: Double

        public init(description: String, details: [Elastic.Elasticsearch.ExplainExplanationDetail], value: Double) {
            self.description = description
            self.details = details
            self.value = value
        }
    }
}
