public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelDeploymentNodesStats: Hashable, Sendable, JSON.Coded {
        public var peakThroughputPerMinute: Int64
        public var routingState: Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingStateAndReason
        public var throughputLastMinute: Int64
        public var averageInferenceTimeMs: Double?
        public var averageInferenceTimeMsLastMinute: Double?
        public var averageInferenceTimeMsExcludingCacheHits: Double?
        public var averageInferenceProcessMemoryRssBytes: Elastic.Elasticsearch.ByteSize?
        public var peakInferenceProcessMemoryRssBytes: Elastic.Elasticsearch.ByteSize?
        public var errorCount: Int64?
        public var inferenceCount: Int64?
        public var inferenceCacheHitCount: Int64?
        public var inferenceCacheHitCountLastMinute: Int64?
        public var lastAccess: Int64?
        public var node: [String: Elastic.Elasticsearch.MlDiscoveryNodeContent]?
        public var numberOfAllocations: Int64?
        public var numberOfPendingRequests: Int64?
        public var rejectedExecutionCount: Int64?
        public var startTime: Int64?
        public var threadsPerAllocation: Int64?
        public var timeoutCount: Int64?

        public init(
            peakThroughputPerMinute: Int64,
            routingState: Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingStateAndReason,
            throughputLastMinute: Int64,
            averageInferenceTimeMs: Double? = nil,
            averageInferenceTimeMsLastMinute: Double? = nil,
            averageInferenceTimeMsExcludingCacheHits: Double? = nil,
            averageInferenceProcessMemoryRssBytes: Elastic.Elasticsearch.ByteSize? = nil,
            peakInferenceProcessMemoryRssBytes: Elastic.Elasticsearch.ByteSize? = nil,
            errorCount: Int64? = nil,
            inferenceCount: Int64? = nil,
            inferenceCacheHitCount: Int64? = nil,
            inferenceCacheHitCountLastMinute: Int64? = nil,
            lastAccess: Int64? = nil,
            node: [String: Elastic.Elasticsearch.MlDiscoveryNodeContent]? = nil,
            numberOfAllocations: Int64? = nil,
            numberOfPendingRequests: Int64? = nil,
            rejectedExecutionCount: Int64? = nil,
            startTime: Int64? = nil,
            threadsPerAllocation: Int64? = nil,
            timeoutCount: Int64? = nil
        ) {
            self.peakThroughputPerMinute = peakThroughputPerMinute
            self.routingState = routingState
            self.throughputLastMinute = throughputLastMinute
            self.averageInferenceTimeMs = averageInferenceTimeMs
            self.averageInferenceTimeMsLastMinute = averageInferenceTimeMsLastMinute
            self.averageInferenceTimeMsExcludingCacheHits = averageInferenceTimeMsExcludingCacheHits
            self.averageInferenceProcessMemoryRssBytes = averageInferenceProcessMemoryRssBytes
            self.peakInferenceProcessMemoryRssBytes = peakInferenceProcessMemoryRssBytes
            self.errorCount = errorCount
            self.inferenceCount = inferenceCount
            self.inferenceCacheHitCount = inferenceCacheHitCount
            self.inferenceCacheHitCountLastMinute = inferenceCacheHitCountLastMinute
            self.lastAccess = lastAccess
            self.node = node
            self.numberOfAllocations = numberOfAllocations
            self.numberOfPendingRequests = numberOfPendingRequests
            self.rejectedExecutionCount = rejectedExecutionCount
            self.startTime = startTime
            self.threadsPerAllocation = threadsPerAllocation
            self.timeoutCount = timeoutCount
        }
    }
}
