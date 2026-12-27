public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesResolveClusterResolveClusterInfo: Hashable, Sendable, JSON.Coded {
        public var connected: Bool
        public var skipUnavailable: Bool
        public var matchingIndices: Bool?
        public var error: String?
        public var version: Elastic.Elasticsearch.ElasticsearchVersionMinInfo?

        public init(connected: Bool, skipUnavailable: Bool, matchingIndices: Bool? = nil, error: String? = nil, version: Elastic.Elasticsearch.ElasticsearchVersionMinInfo? = nil) {
            self.connected = connected
            self.skipUnavailable = skipUnavailable
            self.matchingIndices = matchingIndices
            self.error = error
            self.version = version
        }
    }
}
