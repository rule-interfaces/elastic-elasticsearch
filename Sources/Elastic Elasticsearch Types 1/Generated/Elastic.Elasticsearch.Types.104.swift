public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsSamplerAggregation: Hashable, Sendable, JSON.Coded {
        public var shardSize: Int64?

        public init(shardSize: Int64? = nil) {
            self.shardSize = shardSize
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTimeSeriesAggregation: Hashable, Sendable, JSON.Coded {
        public var size: Int64?
        public var keyed: Bool?

        public init(size: Int64? = nil, keyed: Bool? = nil) {
            self.size = size
            self.keyed = keyed
        }
    }
}
