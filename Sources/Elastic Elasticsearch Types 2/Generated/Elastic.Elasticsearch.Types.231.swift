import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslUntypedDistanceFeatureQuery: Hashable, Sendable, JSON.Coded {
        public var origin: JSON
        public var pivot: JSON
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(origin: JSON, pivot: JSON, field: String, boost: Double? = nil, name: String? = nil) {
            self.origin = origin
            self.pivot = pivot
            self.field = field
            self.boost = boost
            self.name = name
        }
    }
}
