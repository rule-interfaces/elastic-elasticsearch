public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsStatsOutlierDetection: Hashable, Sendable, JSON.Coded {
        public var parameters: Elastic.Elasticsearch.MlOutlierDetectionParameters
        public var timestamp: Int64
        public var timingStats: Elastic.Elasticsearch.MlTimingStats

        public init(parameters: Elastic.Elasticsearch.MlOutlierDetectionParameters, timestamp: Int64, timingStats: Elastic.Elasticsearch.MlTimingStats) {
            self.parameters = parameters
            self.timestamp = timestamp
            self.timingStats = timingStats
        }
    }
}
