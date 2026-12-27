public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceVoyageAIServiceSettings: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var dimensions: Int64?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?
        public var embeddingType: Double?

        public init(modelId: String, dimensions: Int64? = nil, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil, embeddingType: Double? = nil) {
            self.modelId = modelId
            self.dimensions = dimensions
            self.rateLimit = rateLimit
            self.embeddingType = embeddingType
        }
    }
}
