public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpInputBasicAuthentication: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
        }
    }
}
