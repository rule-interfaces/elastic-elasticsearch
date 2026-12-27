public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterFileSystem: Hashable, Sendable, JSON.Coded {
        public var path: String?
        public var mount: String?
        public var type: String?
        public var availableInBytes: Int64?
        public var available: Elastic.Elasticsearch.ByteSize?
        public var freeInBytes: Int64?
        public var free: Elastic.Elasticsearch.ByteSize?
        public var totalInBytes: Int64?
        public var total: Elastic.Elasticsearch.ByteSize?
        public var lowWatermarkFreeSpace: Elastic.Elasticsearch.ByteSize?
        public var lowWatermarkFreeSpaceInBytes: Int64?
        public var highWatermarkFreeSpace: Elastic.Elasticsearch.ByteSize?
        public var highWatermarkFreeSpaceInBytes: Int64?
        public var floodStageFreeSpace: Elastic.Elasticsearch.ByteSize?
        public var floodStageFreeSpaceInBytes: Int64?
        public var frozenFloodStageFreeSpace: Elastic.Elasticsearch.ByteSize?
        public var frozenFloodStageFreeSpaceInBytes: Int64?

        public init(
            path: String? = nil,
            mount: String? = nil,
            type: String? = nil,
            availableInBytes: Int64? = nil,
            available: Elastic.Elasticsearch.ByteSize? = nil,
            freeInBytes: Int64? = nil,
            free: Elastic.Elasticsearch.ByteSize? = nil,
            totalInBytes: Int64? = nil,
            total: Elastic.Elasticsearch.ByteSize? = nil,
            lowWatermarkFreeSpace: Elastic.Elasticsearch.ByteSize? = nil,
            lowWatermarkFreeSpaceInBytes: Int64? = nil,
            highWatermarkFreeSpace: Elastic.Elasticsearch.ByteSize? = nil,
            highWatermarkFreeSpaceInBytes: Int64? = nil,
            floodStageFreeSpace: Elastic.Elasticsearch.ByteSize? = nil,
            floodStageFreeSpaceInBytes: Int64? = nil,
            frozenFloodStageFreeSpace: Elastic.Elasticsearch.ByteSize? = nil,
            frozenFloodStageFreeSpaceInBytes: Int64? = nil
        ) {
            self.path = path
            self.mount = mount
            self.type = type
            self.availableInBytes = availableInBytes
            self.available = available
            self.freeInBytes = freeInBytes
            self.free = free
            self.totalInBytes = totalInBytes
            self.total = total
            self.lowWatermarkFreeSpace = lowWatermarkFreeSpace
            self.lowWatermarkFreeSpaceInBytes = lowWatermarkFreeSpaceInBytes
            self.highWatermarkFreeSpace = highWatermarkFreeSpace
            self.highWatermarkFreeSpaceInBytes = highWatermarkFreeSpaceInBytes
            self.floodStageFreeSpace = floodStageFreeSpace
            self.floodStageFreeSpaceInBytes = floodStageFreeSpaceInBytes
            self.frozenFloodStageFreeSpace = frozenFloodStageFreeSpace
            self.frozenFloodStageFreeSpaceInBytes = frozenFloodStageFreeSpaceInBytes
        }
    }
}
