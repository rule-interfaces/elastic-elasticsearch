public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsAuthorization: Hashable, Sendable, JSON.Coded {
        public var apiKey: Elastic.Elasticsearch.MlApiKeyAuthorization?
        public var roles: [String]?
        public var serviceAccount: String?

        public init(apiKey: Elastic.Elasticsearch.MlApiKeyAuthorization? = nil, roles: [String]? = nil, serviceAccount: String? = nil) {
            self.apiKey = apiKey
            self.roles = roles
            self.serviceAccount = serviceAccount
        }
    }
}
