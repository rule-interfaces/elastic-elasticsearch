public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalMetricDiscountedCumulativeGain: Hashable, Sendable, JSON.Coded {
        public var k: Int64?
        public var normalize: Bool?

        public init(k: Int64? = nil, normalize: Bool? = nil) {
            self.k = k
            self.normalize = normalize
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalMetricExpectedReciprocalRank: Hashable, Sendable, JSON.Coded {
        public var maximumRelevance: Int64
        public var k: Int64?

        public init(maximumRelevance: Int64, k: Int64? = nil) {
            self.maximumRelevance = maximumRelevance
            self.k = k
        }
    }
}
