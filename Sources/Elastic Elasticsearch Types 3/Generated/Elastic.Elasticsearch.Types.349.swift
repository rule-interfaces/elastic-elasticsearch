public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGetServiceAccountsServiceAccountAuthor: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var realm: String
        public var realmType: String
        public var apiKey: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthorApiKey?

        public init(username: String, realm: String, realmType: String, apiKey: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthorApiKey? = nil) {
            self.username = username
            self.realm = realm
            self.realmType = realmType
            self.apiKey = apiKey
        }
    }
}
