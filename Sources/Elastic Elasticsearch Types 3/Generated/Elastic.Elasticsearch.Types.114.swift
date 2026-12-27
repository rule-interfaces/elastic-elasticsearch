public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalMetric: Hashable, Sendable, JSON.Coded {
        public var precision: Elastic.Elasticsearch.RankEvalRankEvalMetricPrecision?
        public var recall: Elastic.Elasticsearch.RankEvalRankEvalMetricRecall?
        public var meanReciprocalRank: Elastic.Elasticsearch.RankEvalRankEvalMetricMeanReciprocalRank?
        public var dcg: Elastic.Elasticsearch.RankEvalRankEvalMetricDiscountedCumulativeGain?
        public var expectedReciprocalRank: Elastic.Elasticsearch.RankEvalRankEvalMetricExpectedReciprocalRank?

        public init(
            precision: Elastic.Elasticsearch.RankEvalRankEvalMetricPrecision? = nil,
            recall: Elastic.Elasticsearch.RankEvalRankEvalMetricRecall? = nil,
            meanReciprocalRank: Elastic.Elasticsearch.RankEvalRankEvalMetricMeanReciprocalRank? = nil,
            dcg: Elastic.Elasticsearch.RankEvalRankEvalMetricDiscountedCumulativeGain? = nil,
            expectedReciprocalRank: Elastic.Elasticsearch.RankEvalRankEvalMetricExpectedReciprocalRank? = nil
        ) {
            self.precision = precision
            self.recall = recall
            self.meanReciprocalRank = meanReciprocalRank
            self.dcg = dcg
            self.expectedReciprocalRank = expectedReciprocalRank
        }
    }
}
