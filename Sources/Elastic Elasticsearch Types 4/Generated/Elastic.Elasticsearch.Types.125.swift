public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoHashGridAggregation: Hashable, Sendable, JSON.Coded {
        public var bounds: Elastic.Elasticsearch.GeoBounds?
        public var field: String?
        public var precision: Elastic.Elasticsearch.GeoHashPrecision?
        public var shardSize: Int64?
        public var size: Int64?

        public init(bounds: Elastic.Elasticsearch.GeoBounds? = nil, field: String? = nil, precision: Elastic.Elasticsearch.GeoHashPrecision? = nil, shardSize: Int64? = nil, size: Int64? = nil) {
            self.bounds = bounds
            self.field = field
            self.precision = precision
            self.shardSize = shardSize
            self.size = size
        }
    }
}
