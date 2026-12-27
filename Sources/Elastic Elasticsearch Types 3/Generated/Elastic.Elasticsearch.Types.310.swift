public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergesStats: Hashable, Sendable, JSON.Coded {
        public var current: Int64
        public var currentDocs: Int64
        public var currentSizeInBytes: Int64
        public var total: Int64
        public var totalAutoThrottleInBytes: Int64
        public var totalDocs: Int64
        public var totalSizeInBytes: Int64
        public var totalStoppedTimeInMillis: Int64
        public var totalThrottledTimeInMillis: Int64
        public var totalTimeInMillis: Int64
        public var currentSize: String?
        public var totalAutoThrottle: String?
        public var totalSize: String?
        public var totalStoppedTime: Elastic.Elasticsearch.Duration?
        public var totalThrottledTime: Elastic.Elasticsearch.Duration?
        public var totalTime: Elastic.Elasticsearch.Duration?

        public init(
            current: Int64,
            currentDocs: Int64,
            currentSizeInBytes: Int64,
            total: Int64,
            totalAutoThrottleInBytes: Int64,
            totalDocs: Int64,
            totalSizeInBytes: Int64,
            totalStoppedTimeInMillis: Int64,
            totalThrottledTimeInMillis: Int64,
            totalTimeInMillis: Int64,
            currentSize: String? = nil,
            totalAutoThrottle: String? = nil,
            totalSize: String? = nil,
            totalStoppedTime: Elastic.Elasticsearch.Duration? = nil,
            totalThrottledTime: Elastic.Elasticsearch.Duration? = nil,
            totalTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.current = current
            self.currentDocs = currentDocs
            self.currentSizeInBytes = currentSizeInBytes
            self.total = total
            self.totalAutoThrottleInBytes = totalAutoThrottleInBytes
            self.totalDocs = totalDocs
            self.totalSizeInBytes = totalSizeInBytes
            self.totalStoppedTimeInMillis = totalStoppedTimeInMillis
            self.totalThrottledTimeInMillis = totalThrottledTimeInMillis
            self.totalTimeInMillis = totalTimeInMillis
            self.currentSize = currentSize
            self.totalAutoThrottle = totalAutoThrottle
            self.totalSize = totalSize
            self.totalStoppedTime = totalStoppedTime
            self.totalThrottledTime = totalThrottledTime
            self.totalTime = totalTime
        }
    }
}
