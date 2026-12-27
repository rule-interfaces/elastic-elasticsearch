public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSlackResult: Hashable, Sendable, JSON.Coded {
        public var message: Elastic.Elasticsearch.WatcherSlackMessage
        public var account: String?

        public init(message: Elastic.Elasticsearch.WatcherSlackMessage, account: String? = nil) {
            self.message = message
            self.account = account
        }
    }
}
