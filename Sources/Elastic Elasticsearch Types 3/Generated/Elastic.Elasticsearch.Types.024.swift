public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingsTimeSeries: Hashable, Sendable, JSON.Coded {
        public var endTime: Elastic.Elasticsearch.DateTime?
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var temporalityField: String?

        public init(endTime: Elastic.Elasticsearch.DateTime? = nil, startTime: Elastic.Elasticsearch.DateTime? = nil, temporalityField: String? = nil) {
            self.endTime = endTime
            self.startTime = startTime
            self.temporalityField = temporalityField
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesQueries: Hashable, Sendable, JSON.Coded {
        public var cache: Elastic.Elasticsearch.IndicesCacheQueries?

        public init(cache: Elastic.Elasticsearch.IndicesCacheQueries? = nil) {
            self.cache = cache
        }
    }
}
