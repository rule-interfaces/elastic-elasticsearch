public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDatafeedTimingStats: Hashable, Sendable, JSON.Coded {
        public var bucketCount: Int64
        public var exponentialAverageSearchTimePerHourMs: Double
        public var jobId: String
        public var searchCount: Int64
        public var totalSearchTimeMs: Double
        public var exponentialAverageCalculationContext: Elastic.Elasticsearch.MlExponentialAverageCalculationContext?
        public var averageSearchTimePerBucketMs: Double?

        public init(
            bucketCount: Int64,
            exponentialAverageSearchTimePerHourMs: Double,
            jobId: String,
            searchCount: Int64,
            totalSearchTimeMs: Double,
            exponentialAverageCalculationContext: Elastic.Elasticsearch.MlExponentialAverageCalculationContext? = nil,
            averageSearchTimePerBucketMs: Double? = nil
        ) {
            self.bucketCount = bucketCount
            self.exponentialAverageSearchTimePerHourMs = exponentialAverageSearchTimePerHourMs
            self.jobId = jobId
            self.searchCount = searchCount
            self.totalSearchTimeMs = totalSearchTimeMs
            self.exponentialAverageCalculationContext = exponentialAverageCalculationContext
            self.averageSearchTimePerBucketMs = averageSearchTimePerBucketMs
        }
    }
}
