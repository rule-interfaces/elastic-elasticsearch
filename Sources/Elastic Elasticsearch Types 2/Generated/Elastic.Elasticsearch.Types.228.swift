public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextEmbedding: Hashable, Sendable, JSON.Coded {
        public var modelText: String
        public var modelId: String?

        public init(modelText: String, modelId: String? = nil) {
            self.modelText = modelText
            self.modelId = modelId
        }
    }
}
