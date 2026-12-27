public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJobForecastStatistics: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var forecastedJobs: Int64
        public var memoryBytes: Elastic.Elasticsearch.MlJobStatistics?
        public var processingTimeMs: Elastic.Elasticsearch.MlJobStatistics?
        public var records: Elastic.Elasticsearch.MlJobStatistics?
        public var status: [String: Int64]?

        public init(
            total: Int64,
            forecastedJobs: Int64,
            memoryBytes: Elastic.Elasticsearch.MlJobStatistics? = nil,
            processingTimeMs: Elastic.Elasticsearch.MlJobStatistics? = nil,
            records: Elastic.Elasticsearch.MlJobStatistics? = nil,
            status: [String: Int64]? = nil
        ) {
            self.total = total
            self.forecastedJobs = forecastedJobs
            self.memoryBytes = memoryBytes
            self.processingTimeMs = processingTimeMs
            self.records = records
            self.status = status
        }
    }
}
