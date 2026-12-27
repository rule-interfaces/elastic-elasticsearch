public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsStatsMemoryUsage: Hashable, Sendable, JSON.Coded {
        public var peakUsageBytes: Int64
        public var status: String
        public var memoryReestimateBytes: Int64?
        public var timestamp: Int64?

        public init(peakUsageBytes: Int64, status: String, memoryReestimateBytes: Int64? = nil, timestamp: Int64? = nil) {
            self.peakUsageBytes = peakUsageBytes
            self.status = status
            self.memoryReestimateBytes = memoryReestimateBytes
            self.timestamp = timestamp
        }
    }
}
