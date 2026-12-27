public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRequests: Hashable, Sendable, JSON.Coded {
        public var cache: Elastic.Elasticsearch.IndicesCacheRequests?

        public init(cache: Elastic.Elasticsearch.IndicesCacheRequests? = nil) {
            self.cache = cache
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexingSlowlogSettings: Hashable, Sendable, JSON.Coded {
        public var level: String?
        public var source: Int64?
        public var reformat: Bool?
        public var threshold: Elastic.Elasticsearch.IndicesIndexingSlowlogTresholds?

        public init(level: String? = nil, source: Int64? = nil, reformat: Bool? = nil, threshold: Elastic.Elasticsearch.IndicesIndexingSlowlogTresholds? = nil) {
            self.level = level
            self.source = source
            self.reformat = reformat
            self.threshold = threshold
        }
    }
}
