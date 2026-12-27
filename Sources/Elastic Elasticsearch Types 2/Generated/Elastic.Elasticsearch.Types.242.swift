public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslRankFeatureFunctionSigmoid: Hashable, Sendable, JSON.Coded {
        public var pivot: Double
        public var exponent: Double

        public init(pivot: Double, exponent: Double) {
            self.pivot = pivot
            self.exponent = exponent
        }
    }
}
