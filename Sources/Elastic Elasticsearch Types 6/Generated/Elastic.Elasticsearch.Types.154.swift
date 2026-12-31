public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSearchInput: Hashable, Sendable, JSON.Coded {
        public var request: Elastic.Elasticsearch.WatcherSearchInputRequestDefinition
        public var extract: [String]?
        public var timeout: Elastic.Elasticsearch.Duration?

        @inline(never)
        public init(request: Elastic.Elasticsearch.WatcherSearchInputRequestDefinition, extract: [String]? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.request = request
            self.extract = extract
            self.timeout = timeout
        }
    }
}
