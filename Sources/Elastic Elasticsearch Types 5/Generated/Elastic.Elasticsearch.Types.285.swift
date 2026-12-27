public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherEmailResult: Hashable, Sendable, JSON.Coded {
        public var message: Elastic.Elasticsearch.WatcherEmail
        public var account: String?
        public var reason: String?

        public init(message: Elastic.Elasticsearch.WatcherEmail, account: String? = nil, reason: String? = nil) {
            self.message = message
            self.account = account
            self.reason = reason
        }
    }
}
