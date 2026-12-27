public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherArrayCompareCondition: Hashable, Sendable, JSON.Coded {
        public var path: String
        @Rest
        public var additional: [String: Elastic.Elasticsearch.WatcherArrayCompareOpParams]

        public init(path: String, additional: [String: Elastic.Elasticsearch.WatcherArrayCompareOpParams] = [:]) {
            self.path = path
            self.additional = additional
        }
    }
}
