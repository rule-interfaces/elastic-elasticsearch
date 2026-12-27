public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsStatsHyperparameters: Hashable, Sendable, JSON.Coded {
        public var hyperparameters: Elastic.Elasticsearch.MlHyperparameters
        public var iteration: Int64
        public var timestamp: Int64
        public var timingStats: Elastic.Elasticsearch.MlTimingStats
        public var validationLoss: Elastic.Elasticsearch.MlValidationLoss

        public init(
            hyperparameters: Elastic.Elasticsearch.MlHyperparameters,
            iteration: Int64,
            timestamp: Int64,
            timingStats: Elastic.Elasticsearch.MlTimingStats,
            validationLoss: Elastic.Elasticsearch.MlValidationLoss
        ) {
            self.hyperparameters = hyperparameters
            self.iteration = iteration
            self.timestamp = timestamp
            self.timingStats = timingStats
            self.validationLoss = validationLoss
        }
    }
}
