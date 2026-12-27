public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataCounts: Hashable, Sendable, JSON.Coded {
        public var bucketCount: Int64
        public var emptyBucketCount: Int64
        public var inputBytes: Int64
        public var inputFieldCount: Int64
        public var inputRecordCount: Int64
        public var invalidDateCount: Int64
        public var jobId: String
        public var missingFieldCount: Int64
        public var outOfOrderTimestampCount: Int64
        public var processedFieldCount: Int64
        public var processedRecordCount: Int64
        public var sparseBucketCount: Int64
        public var earliestRecordTimestamp: Int64?
        public var lastDataTime: Int64?
        public var latestEmptyBucketTimestamp: Int64?
        public var latestRecordTimestamp: Int64?
        public var latestSparseBucketTimestamp: Int64?
        public var latestBucketTimestamp: Int64?
        public var logTime: Int64?

        public init(
            bucketCount: Int64,
            emptyBucketCount: Int64,
            inputBytes: Int64,
            inputFieldCount: Int64,
            inputRecordCount: Int64,
            invalidDateCount: Int64,
            jobId: String,
            missingFieldCount: Int64,
            outOfOrderTimestampCount: Int64,
            processedFieldCount: Int64,
            processedRecordCount: Int64,
            sparseBucketCount: Int64,
            earliestRecordTimestamp: Int64? = nil,
            lastDataTime: Int64? = nil,
            latestEmptyBucketTimestamp: Int64? = nil,
            latestRecordTimestamp: Int64? = nil,
            latestSparseBucketTimestamp: Int64? = nil,
            latestBucketTimestamp: Int64? = nil,
            logTime: Int64? = nil
        ) {
            self.bucketCount = bucketCount
            self.emptyBucketCount = emptyBucketCount
            self.inputBytes = inputBytes
            self.inputFieldCount = inputFieldCount
            self.inputRecordCount = inputRecordCount
            self.invalidDateCount = invalidDateCount
            self.jobId = jobId
            self.missingFieldCount = missingFieldCount
            self.outOfOrderTimestampCount = outOfOrderTimestampCount
            self.processedFieldCount = processedFieldCount
            self.processedRecordCount = processedRecordCount
            self.sparseBucketCount = sparseBucketCount
            self.earliestRecordTimestamp = earliestRecordTimestamp
            self.lastDataTime = lastDataTime
            self.latestEmptyBucketTimestamp = latestEmptyBucketTimestamp
            self.latestRecordTimestamp = latestRecordTimestamp
            self.latestSparseBucketTimestamp = latestSparseBucketTimestamp
            self.latestBucketTimestamp = latestBucketTimestamp
            self.logTime = logTime
        }
    }
}
