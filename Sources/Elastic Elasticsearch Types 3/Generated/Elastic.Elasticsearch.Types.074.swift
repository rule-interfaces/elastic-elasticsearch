public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceHuggingFaceServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var url: String
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?
        public var modelId: String?

        public init(apiKey: String, url: String, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil, modelId: String? = nil) {
            self.apiKey = apiKey
            self.url = url
            self.rateLimit = rateLimit
            self.modelId = modelId
        }
    }
}
