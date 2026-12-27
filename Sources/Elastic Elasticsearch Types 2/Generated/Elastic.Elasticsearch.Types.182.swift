public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalMetricPrecision: Hashable, Sendable, JSON.Coded {
        public var k: Int64?
        public var relevantRatingThreshold: Int64?
        public var ignoreUnlabeled: Bool?

        public init(k: Int64? = nil, relevantRatingThreshold: Int64? = nil, ignoreUnlabeled: Bool? = nil) {
            self.k = k
            self.relevantRatingThreshold = relevantRatingThreshold
            self.ignoreUnlabeled = ignoreUnlabeled
        }
    }
}
