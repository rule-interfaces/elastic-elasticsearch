public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeohexGridAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var precision: Int64?
        public var bounds: Elastic.Elasticsearch.GeoBounds?
        public var size: Int64?
        public var shardSize: Int64?

        public init(field: String, precision: Int64? = nil, bounds: Elastic.Elasticsearch.GeoBounds? = nil, size: Int64? = nil, shardSize: Int64? = nil) {
            self.field = field
            self.precision = precision
            self.bounds = bounds
            self.size = size
            self.shardSize = shardSize
        }
    }
}
