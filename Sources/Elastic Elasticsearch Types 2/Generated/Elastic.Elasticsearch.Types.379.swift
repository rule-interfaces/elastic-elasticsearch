public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesFileSystemTotal: Hashable, Sendable, JSON.Coded {
        public var available: String?
        public var availableInBytes: Int64?
        public var free: String?
        public var freeInBytes: Int64?
        public var total: String?
        public var totalInBytes: Int64?

        public init(available: String? = nil, availableInBytes: Int64? = nil, free: String? = nil, freeInBytes: Int64? = nil, total: String? = nil, totalInBytes: Int64? = nil) {
            self.available = available
            self.availableInBytes = availableInBytes
            self.free = free
            self.freeInBytes = freeInBytes
            self.total = total
            self.totalInBytes = totalInBytes
        }
    }
}
