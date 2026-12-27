public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMutualInformationHeuristic: Hashable, Sendable, JSON.Coded {
        public var backgroundIsSuperset: Bool?
        public var includeNegatives: Bool?

        public init(backgroundIsSuperset: Bool? = nil, includeNegatives: Bool? = nil) {
            self.backgroundIsSuperset = backgroundIsSuperset
            self.includeNegatives = includeNegatives
        }
    }
}
