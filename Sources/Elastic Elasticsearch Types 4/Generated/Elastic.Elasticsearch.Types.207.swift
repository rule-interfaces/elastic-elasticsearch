public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsStatsContainer: Hashable, Sendable, JSON.Coded {
        public var classificationStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsHyperparameters?
        public var outlierDetectionStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsOutlierDetection?
        public var regressionStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsHyperparameters?

        public init(
            classificationStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsHyperparameters? = nil,
            outlierDetectionStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsOutlierDetection? = nil,
            regressionStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsHyperparameters? = nil
        ) {
            self.classificationStats = classificationStats
            self.outlierDetectionStats = outlierDetectionStats
            self.regressionStats = regressionStats
        }
    }
}
