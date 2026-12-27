public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAmazonBedrockServiceSettings: Hashable, Sendable, JSON.Coded {
        public var accessKey: String
        public var model: String
        public var region: String
        public var secretKey: String
        public var provider: String?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(accessKey: String, model: String, region: String, secretKey: String, provider: String? = nil, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil) {
            self.accessKey = accessKey
            self.model = model
            self.region = region
            self.secretKey = secretKey
            self.provider = provider
            self.rateLimit = rateLimit
        }
    }
}
