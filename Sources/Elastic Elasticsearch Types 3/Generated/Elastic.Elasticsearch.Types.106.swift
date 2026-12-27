public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDelayedDataCheckConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var checkWindow: Elastic.Elasticsearch.Duration?

        public init(enabled: Bool, checkWindow: Elastic.Elasticsearch.Duration? = nil) {
            self.enabled = enabled
            self.checkWindow = checkWindow
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesOptions: Hashable, Sendable, JSON.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcards?
        public var ignoreUnavailable: Bool?
        public var ignoreThrottled: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcards? = nil, ignoreUnavailable: Bool? = nil, ignoreThrottled: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.ignoreThrottled = ignoreThrottled
        }
    }
}
