public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsReverseNestedAggregation: Hashable, Sendable, JSON.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRandomSamplerAggregation: Hashable, Sendable, JSON.Coded {
        public var probability: Double
        public var seed: Int64?
        public var shardSeed: Int64?

        public init(probability: Double, seed: Int64? = nil, shardSeed: Int64? = nil) {
            self.probability = probability
            self.seed = seed
            self.shardSeed = shardSeed
        }
    }
}
