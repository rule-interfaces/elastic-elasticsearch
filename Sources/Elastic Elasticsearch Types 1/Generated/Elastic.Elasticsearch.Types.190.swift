public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsPValueHeuristic: Hashable, Sendable, JSON.Coded {
        public var backgroundIsSuperset: Bool?
        public var normalizeAbove: Int64?

        public init(backgroundIsSuperset: Bool? = nil, normalizeAbove: Int64? = nil) {
            self.backgroundIsSuperset = backgroundIsSuperset
            self.normalizeAbove = normalizeAbove
        }
    }
}
