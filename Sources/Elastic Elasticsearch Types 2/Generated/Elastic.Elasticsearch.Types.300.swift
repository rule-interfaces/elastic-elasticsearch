public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesAllocations: Hashable, Sendable, JSON.Coded {
        public var shards: Int64?
        public var undesiredShards: Int64?
        public var forecastedIngestLoad: Double?
        public var forecastedDiskUsage: String?
        public var forecastedDiskUsageInBytes: Int64?
        public var currentDiskUsage: String?
        public var currentDiskUsageInBytes: Int64?

        public init(
            shards: Int64? = nil,
            undesiredShards: Int64? = nil,
            forecastedIngestLoad: Double? = nil,
            forecastedDiskUsage: String? = nil,
            forecastedDiskUsageInBytes: Int64? = nil,
            currentDiskUsage: String? = nil,
            currentDiskUsageInBytes: Int64? = nil
        ) {
            self.shards = shards
            self.undesiredShards = undesiredShards
            self.forecastedIngestLoad = forecastedIngestLoad
            self.forecastedDiskUsage = forecastedDiskUsage
            self.forecastedDiskUsageInBytes = forecastedDiskUsageInBytes
            self.currentDiskUsage = currentDiskUsage
            self.currentDiskUsageInBytes = currentDiskUsageInBytes
        }
    }
}
