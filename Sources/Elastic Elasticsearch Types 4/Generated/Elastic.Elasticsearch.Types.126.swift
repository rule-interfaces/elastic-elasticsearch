public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoTileGridAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var precision: Int64?
        public var shardSize: Int64?
        public var size: Int64?
        public var bounds: Elastic.Elasticsearch.GeoBounds?

        public init(field: String? = nil, precision: Int64? = nil, shardSize: Int64? = nil, size: Int64? = nil, bounds: Elastic.Elasticsearch.GeoBounds? = nil) {
            self.field = field
            self.precision = precision
            self.shardSize = shardSize
            self.size = size
            self.bounds = bounds
        }
    }
}
