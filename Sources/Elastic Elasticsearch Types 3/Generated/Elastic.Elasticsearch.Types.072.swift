public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceGroqServiceSettings: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var apiKey: String?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(modelId: String, apiKey: String? = nil, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil) {
            self.modelId = modelId
            self.apiKey = apiKey
            self.rateLimit = rateLimit
        }
    }
}
