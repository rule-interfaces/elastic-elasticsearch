public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpInputAuthentication: Hashable, Sendable, JSON.Coded {
        public var basic: Elastic.Elasticsearch.WatcherHttpInputBasicAuthentication

        public init(basic: Elastic.Elasticsearch.WatcherHttpInputBasicAuthentication) {
            self.basic = basic
        }
    }
}
