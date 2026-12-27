public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAzureAiStudioServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var endpointType: String
        public var target: String
        public var provider: String
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(apiKey: String, endpointType: String, target: String, provider: String, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil) {
            self.apiKey = apiKey
            self.endpointType = endpointType
            self.target = target
            self.provider = provider
            self.rateLimit = rateLimit
        }
    }
}
