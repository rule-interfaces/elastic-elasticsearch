import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoShapeQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var ignoreUnmapped: Bool?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.QueryDslGeoShapeFieldQuery]

        public init(boost: Double? = nil, name: String? = nil, ignoreUnmapped: Bool? = nil, additional: [String: Elastic.Elasticsearch.QueryDslGeoShapeFieldQuery] = [:]) {
            self.boost = boost
            self.name = name
            self.ignoreUnmapped = ignoreUnmapped
            self.additional = additional
        }
    }
}
