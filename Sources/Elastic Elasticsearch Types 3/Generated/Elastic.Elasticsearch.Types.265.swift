import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslDateDistanceFeatureQuery: Hashable, Sendable, JSON.Coded {
        public var origin: String
        public var pivot: Elastic.Elasticsearch.Duration
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(origin: String, pivot: Elastic.Elasticsearch.Duration, field: String, boost: Double? = nil, name: String? = nil) {
            self.origin = origin
            self.pivot = pivot
            self.field = field
            self.boost = boost
            self.name = name
        }
    }
}
