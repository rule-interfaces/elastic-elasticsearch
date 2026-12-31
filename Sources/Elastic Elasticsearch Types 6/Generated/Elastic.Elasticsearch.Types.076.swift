public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherInputContainer: Hashable, Sendable, JSON.Coded {
        public var chain: Elastic.Elasticsearch.WatcherChainInput?
        public var http: Elastic.Elasticsearch.WatcherHttpInput?
        public var search: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherSearchInput>?
        public var simple: [String: JSON]?
        public var transform: Elastic.Elasticsearch.TransformContainer?

        public init(
            chain: Elastic.Elasticsearch.WatcherChainInput? = nil,
            http: Elastic.Elasticsearch.WatcherHttpInput? = nil,
            search: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherSearchInput>? = nil,
            simple: [String: JSON]? = nil,
            transform: Elastic.Elasticsearch.TransformContainer? = nil
        ) {
            self.chain = chain
            self.http = http
            self.search = search
            self.simple = simple
            self.transform = transform
        }
    }
}
