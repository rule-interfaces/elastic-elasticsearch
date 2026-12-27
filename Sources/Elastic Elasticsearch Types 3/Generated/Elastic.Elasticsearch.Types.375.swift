public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsOperatingSystemMemoryInfo: Hashable, Sendable, JSON.Coded {
        public var freeInBytes: Int64
        public var freePercent: Int64
        public var totalInBytes: Int64
        public var usedInBytes: Int64
        public var usedPercent: Int64
        public var adjustedTotalInBytes: Int64?
        public var adjustedTotal: Elastic.Elasticsearch.ByteSize?
        public var free: Elastic.Elasticsearch.ByteSize?
        public var total: Elastic.Elasticsearch.ByteSize?
        public var used: Elastic.Elasticsearch.ByteSize?

        public init(
            freeInBytes: Int64,
            freePercent: Int64,
            totalInBytes: Int64,
            usedInBytes: Int64,
            usedPercent: Int64,
            adjustedTotalInBytes: Int64? = nil,
            adjustedTotal: Elastic.Elasticsearch.ByteSize? = nil,
            free: Elastic.Elasticsearch.ByteSize? = nil,
            total: Elastic.Elasticsearch.ByteSize? = nil,
            used: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.freeInBytes = freeInBytes
            self.freePercent = freePercent
            self.totalInBytes = totalInBytes
            self.usedInBytes = usedInBytes
            self.usedPercent = usedPercent
            self.adjustedTotalInBytes = adjustedTotalInBytes
            self.adjustedTotal = adjustedTotal
            self.free = free
            self.total = total
            self.used = used
        }
    }
}
