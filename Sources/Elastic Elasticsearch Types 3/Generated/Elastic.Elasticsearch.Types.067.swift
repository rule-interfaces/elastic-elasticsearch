public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceGoogleAiStudioServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var modelId: String
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(apiKey: String, modelId: String, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil) {
            self.apiKey = apiKey
            self.modelId = modelId
            self.rateLimit = rateLimit
        }
    }
}
