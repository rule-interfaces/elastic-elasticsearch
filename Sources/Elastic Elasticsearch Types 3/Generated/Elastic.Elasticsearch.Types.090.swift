public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceWatsonxServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var apiVersion: String
        public var modelId: String
        public var projectId: String
        public var url: String
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(apiKey: String, apiVersion: String, modelId: String, projectId: String, url: String, rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil) {
            self.apiKey = apiKey
            self.apiVersion = apiVersion
            self.modelId = modelId
            self.projectId = projectId
            self.url = url
            self.rateLimit = rateLimit
        }
    }
}
