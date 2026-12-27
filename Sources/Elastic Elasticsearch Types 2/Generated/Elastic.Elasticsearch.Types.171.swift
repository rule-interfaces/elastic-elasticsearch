public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJobTimingStats: Hashable, Sendable, JSON.Coded {
        public var bucketCount: Int64
        public var exponentialAverageBucketProcessingTimePerHourMs: Double
        public var jobId: String
        public var totalBucketProcessingTimeMs: Double
        public var averageBucketProcessingTimeMs: Double?
        public var exponentialAverageBucketProcessingTimeMs: Double?
        public var maximumBucketProcessingTimeMs: Double?
        public var minimumBucketProcessingTimeMs: Double?

        public init(
            bucketCount: Int64,
            exponentialAverageBucketProcessingTimePerHourMs: Double,
            jobId: String,
            totalBucketProcessingTimeMs: Double,
            averageBucketProcessingTimeMs: Double? = nil,
            exponentialAverageBucketProcessingTimeMs: Double? = nil,
            maximumBucketProcessingTimeMs: Double? = nil,
            minimumBucketProcessingTimeMs: Double? = nil
        ) {
            self.bucketCount = bucketCount
            self.exponentialAverageBucketProcessingTimePerHourMs = exponentialAverageBucketProcessingTimePerHourMs
            self.jobId = jobId
            self.totalBucketProcessingTimeMs = totalBucketProcessingTimeMs
            self.averageBucketProcessingTimeMs = averageBucketProcessingTimeMs
            self.exponentialAverageBucketProcessingTimeMs = exponentialAverageBucketProcessingTimeMs
            self.maximumBucketProcessingTimeMs = maximumBucketProcessingTimeMs
            self.minimumBucketProcessingTimeMs = minimumBucketProcessingTimeMs
        }
    }
}
