public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryRecoveryIndexStatus: Hashable, Sendable, JSON.Coded {
        public var files: Elastic.Elasticsearch.IndicesRecoveryRecoveryFiles
        public var size: Elastic.Elasticsearch.IndicesRecoveryRecoveryBytes
        public var sourceThrottleTimeInMillis: Int64
        public var targetThrottleTimeInMillis: Int64
        public var totalTimeInMillis: Int64
        public var bytes: Elastic.Elasticsearch.IndicesRecoveryRecoveryBytes?
        public var sourceThrottleTime: Elastic.Elasticsearch.Duration?
        public var targetThrottleTime: Elastic.Elasticsearch.Duration?
        public var totalTime: Elastic.Elasticsearch.Duration?

        public init(
            files: Elastic.Elasticsearch.IndicesRecoveryRecoveryFiles,
            size: Elastic.Elasticsearch.IndicesRecoveryRecoveryBytes,
            sourceThrottleTimeInMillis: Int64,
            targetThrottleTimeInMillis: Int64,
            totalTimeInMillis: Int64,
            bytes: Elastic.Elasticsearch.IndicesRecoveryRecoveryBytes? = nil,
            sourceThrottleTime: Elastic.Elasticsearch.Duration? = nil,
            targetThrottleTime: Elastic.Elasticsearch.Duration? = nil,
            totalTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.files = files
            self.size = size
            self.sourceThrottleTimeInMillis = sourceThrottleTimeInMillis
            self.targetThrottleTimeInMillis = targetThrottleTimeInMillis
            self.totalTimeInMillis = totalTimeInMillis
            self.bytes = bytes
            self.sourceThrottleTime = sourceThrottleTime
            self.targetThrottleTime = targetThrottleTime
            self.totalTime = totalTime
        }
    }
}
