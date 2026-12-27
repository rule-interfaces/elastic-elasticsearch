public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAzureOpenAIServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiVersion: String
        public var deploymentId: String
        public var resourceName: String
        public var apiKey: String?
        public var clientId: String?
        public var clientSecret: String?
        public var entraId: String?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?
        public var scopes: [String]?
        public var tenantId: String?

        public init(
            apiVersion: String,
            deploymentId: String,
            resourceName: String,
            apiKey: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            entraId: String? = nil,
            rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil,
            scopes: [String]? = nil,
            tenantId: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.deploymentId = deploymentId
            self.resourceName = resourceName
            self.apiKey = apiKey
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.entraId = entraId
            self.rateLimit = rateLimit
            self.scopes = scopes
            self.tenantId = tenantId
        }
    }
}
