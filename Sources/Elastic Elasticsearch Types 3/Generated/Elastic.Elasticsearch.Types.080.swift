public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceMistralServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var model: String
        public var maxInputTokens: Int64?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(apiKey: String, model: String, maxInputTokens: Int64? = nil, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil) {
            self.apiKey = apiKey
            self.model = model
            self.maxInputTokens = maxInputTokens
            self.rateLimit = rateLimit
        }
    }
}
