public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesExtendedMemoryStats: Hashable, Sendable, JSON.Coded {
        public var adjustedTotal: String?
        public var adjustedTotalInBytes: Int64?
        public var resident: String?
        public var residentInBytes: Int64?
        public var share: String?
        public var shareInBytes: Int64?
        public var totalVirtual: String?
        public var totalVirtualInBytes: Int64?
        public var total: String?
        public var totalInBytes: Int64?
        public var free: String?
        public var freeInBytes: Int64?
        public var used: String?
        public var usedInBytes: Int64?
        public var freePercent: Int64?
        public var usedPercent: Int64?

        public init(
            adjustedTotal: String? = nil,
            adjustedTotalInBytes: Int64? = nil,
            resident: String? = nil,
            residentInBytes: Int64? = nil,
            share: String? = nil,
            shareInBytes: Int64? = nil,
            totalVirtual: String? = nil,
            totalVirtualInBytes: Int64? = nil,
            total: String? = nil,
            totalInBytes: Int64? = nil,
            free: String? = nil,
            freeInBytes: Int64? = nil,
            used: String? = nil,
            usedInBytes: Int64? = nil,
            freePercent: Int64? = nil,
            usedPercent: Int64? = nil
        ) {
            self.adjustedTotal = adjustedTotal
            self.adjustedTotalInBytes = adjustedTotalInBytes
            self.resident = resident
            self.residentInBytes = residentInBytes
            self.share = share
            self.shareInBytes = shareInBytes
            self.totalVirtual = totalVirtual
            self.totalVirtualInBytes = totalVirtualInBytes
            self.total = total
            self.totalInBytes = totalInBytes
            self.free = free
            self.freeInBytes = freeInBytes
            self.used = used
            self.usedInBytes = usedInBytes
            self.freePercent = freePercent
            self.usedPercent = usedPercent
        }
    }
}
