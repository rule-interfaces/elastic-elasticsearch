public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexRemoteSource: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var connectTimeout: Elastic.Elasticsearch.Duration?
        public var headers: [String: String]?
        public var username: String?
        public var password: String?
        public var apiKey: String?
        public var socketTimeout: Elastic.Elasticsearch.Duration?

        public init(
            host: String,
            connectTimeout: Elastic.Elasticsearch.Duration? = nil,
            headers: [String: String]? = nil,
            username: String? = nil,
            password: String? = nil,
            apiKey: String? = nil,
            socketTimeout: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.host = host
            self.connectTimeout = connectTimeout
            self.headers = headers
            self.username = username
            self.password = password
            self.apiKey = apiKey
            self.socketTimeout = socketTimeout
        }
    }
}
