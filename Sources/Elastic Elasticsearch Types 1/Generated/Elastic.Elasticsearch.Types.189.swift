public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsChiSquareHeuristic: Hashable, Sendable, JSON.Coded {
        public var backgroundIsSuperset: Bool
        public var includeNegatives: Bool

        public init(backgroundIsSuperset: Bool, includeNegatives: Bool) {
            self.backgroundIsSuperset = backgroundIsSuperset
            self.includeNegatives = includeNegatives
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGoogleNormalizedDistanceHeuristic: Hashable, Sendable, JSON.Coded {
        public var backgroundIsSuperset: Bool?

        public init(backgroundIsSuperset: Bool? = nil) {
            self.backgroundIsSuperset = backgroundIsSuperset
        }
    }
}
