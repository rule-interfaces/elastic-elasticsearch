public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLearningToRank: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var params: [String: JSON]?

        public init(modelId: String, params: [String: JSON]? = nil) {
            self.modelId = modelId
            self.params = params
        }
    }
}
