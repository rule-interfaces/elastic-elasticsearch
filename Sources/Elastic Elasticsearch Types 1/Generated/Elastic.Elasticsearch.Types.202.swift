public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainDiskUsage: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var totalBytes: Int64
        public var usedBytes: Int64
        public var freeBytes: Int64
        public var freeDiskPercent: Double
        public var usedDiskPercent: Double

        public init(path: String, totalBytes: Int64, usedBytes: Int64, freeBytes: Int64, freeDiskPercent: Double, usedDiskPercent: Double) {
            self.path = path
            self.totalBytes = totalBytes
            self.usedBytes = usedBytes
            self.freeBytes = freeBytes
            self.freeDiskPercent = freeDiskPercent
            self.usedDiskPercent = usedDiskPercent
        }
    }
}
