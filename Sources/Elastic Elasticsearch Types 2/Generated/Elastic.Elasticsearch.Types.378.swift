public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesDataPathStats: Hashable, Sendable, JSON.Coded {
        public var available: String?
        public var availableInBytes: Int64?
        public var diskQueue: String?
        public var diskReads: Int64?
        public var diskReadSize: String?
        public var diskReadSizeInBytes: Int64?
        public var diskWrites: Int64?
        public var diskWriteSize: String?
        public var diskWriteSizeInBytes: Int64?
        public var free: String?
        public var freeInBytes: Int64?
        public var lowWatermarkFreeSpace: String?
        public var lowWatermarkFreeSpaceInBytes: Int64?
        public var highWatermarkFreeSpace: String?
        public var highWatermarkFreeSpaceInBytes: Int64?
        public var floodStageFreeSpace: String?
        public var floodStageFreeSpaceInBytes: Int64?
        public var frozenFloodStageFreeSpace: String?
        public var frozenFloodStageFreeSpaceInBytes: Int64?
        public var mount: String?
        public var path: String?
        public var total: String?
        public var totalInBytes: Int64?
        public var type: String?

        public init(
            available: String? = nil,
            availableInBytes: Int64? = nil,
            diskQueue: String? = nil,
            diskReads: Int64? = nil,
            diskReadSize: String? = nil,
            diskReadSizeInBytes: Int64? = nil,
            diskWrites: Int64? = nil,
            diskWriteSize: String? = nil,
            diskWriteSizeInBytes: Int64? = nil,
            free: String? = nil,
            freeInBytes: Int64? = nil,
            lowWatermarkFreeSpace: String? = nil,
            lowWatermarkFreeSpaceInBytes: Int64? = nil,
            highWatermarkFreeSpace: String? = nil,
            highWatermarkFreeSpaceInBytes: Int64? = nil,
            floodStageFreeSpace: String? = nil,
            floodStageFreeSpaceInBytes: Int64? = nil,
            frozenFloodStageFreeSpace: String? = nil,
            frozenFloodStageFreeSpaceInBytes: Int64? = nil,
            mount: String? = nil,
            path: String? = nil,
            total: String? = nil,
            totalInBytes: Int64? = nil,
            type: String? = nil
        ) {
            self.available = available
            self.availableInBytes = availableInBytes
            self.diskQueue = diskQueue
            self.diskReads = diskReads
            self.diskReadSize = diskReadSize
            self.diskReadSizeInBytes = diskReadSizeInBytes
            self.diskWrites = diskWrites
            self.diskWriteSize = diskWriteSize
            self.diskWriteSizeInBytes = diskWriteSizeInBytes
            self.free = free
            self.freeInBytes = freeInBytes
            self.lowWatermarkFreeSpace = lowWatermarkFreeSpace
            self.lowWatermarkFreeSpaceInBytes = lowWatermarkFreeSpaceInBytes
            self.highWatermarkFreeSpace = highWatermarkFreeSpace
            self.highWatermarkFreeSpaceInBytes = highWatermarkFreeSpaceInBytes
            self.floodStageFreeSpace = floodStageFreeSpace
            self.floodStageFreeSpaceInBytes = floodStageFreeSpaceInBytes
            self.frozenFloodStageFreeSpace = frozenFloodStageFreeSpace
            self.frozenFloodStageFreeSpaceInBytes = frozenFloodStageFreeSpaceInBytes
            self.mount = mount
            self.path = path
            self.total = total
            self.totalInBytes = totalInBytes
            self.type = type
        }
    }
}
