import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoGridQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var geotile: String?
        public var geohash: String?
        public var geohex: String?

        public init(boost: Double? = nil, name: String? = nil, geotile: String? = nil, geohash: String? = nil, geohex: String? = nil) {
            self.boost = boost
            self.name = name
            self.geotile = geotile
            self.geohash = geohash
            self.geohex = geohex
        }
    }
}
