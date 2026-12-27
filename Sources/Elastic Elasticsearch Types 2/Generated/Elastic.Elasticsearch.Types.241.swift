public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslRankFeatureFunctionSaturation: Hashable, Sendable, JSON.Coded {
        public var pivot: Double?

        public init(pivot: Double? = nil) {
            self.pivot = pivot
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslRankFeatureFunctionLogarithm: Hashable, Sendable, JSON.Coded {
        public var scalingFactor: Double

        public init(scalingFactor: Double) {
            self.scalingFactor = scalingFactor
        }
    }
}
