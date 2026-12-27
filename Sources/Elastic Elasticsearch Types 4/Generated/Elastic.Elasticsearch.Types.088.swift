public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalMetricDetail: Hashable, Sendable, JSON.Coded {
        public var metricScore: Double
        public var took: Int64
        public var unratedDocs: [Elastic.Elasticsearch.RankEvalUnratedDocument]
        public var hits: [Elastic.Elasticsearch.RankEvalRankEvalHitItem]
        public var metricDetails: [String: [String: JSON]]

        public init(
            metricScore: Double,
            took: Int64,
            unratedDocs: [Elastic.Elasticsearch.RankEvalUnratedDocument],
            hits: [Elastic.Elasticsearch.RankEvalRankEvalHitItem],
            metricDetails: [String: [String: JSON]]
        ) {
            self.metricScore = metricScore
            self.took = took
            self.unratedDocs = unratedDocs
            self.hits = hits
            self.metricDetails = metricDetails
        }
    }
}
