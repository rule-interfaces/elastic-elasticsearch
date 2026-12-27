public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageJobUsage: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var createdBy: [String: Int64]
        public var detectors: Elastic.Elasticsearch.MlJobStatistics
        public var forecasts: Elastic.Elasticsearch.XpackUsageMlJobForecasts
        public var modelSize: Elastic.Elasticsearch.MlJobStatistics

        public init(
            count: Int64,
            createdBy: [String: Int64],
            detectors: Elastic.Elasticsearch.MlJobStatistics,
            forecasts: Elastic.Elasticsearch.XpackUsageMlJobForecasts,
            modelSize: Elastic.Elasticsearch.MlJobStatistics
        ) {
            self.count = count
            self.createdBy = createdBy
            self.detectors = detectors
            self.forecasts = forecasts
            self.modelSize = modelSize
        }
    }
}
