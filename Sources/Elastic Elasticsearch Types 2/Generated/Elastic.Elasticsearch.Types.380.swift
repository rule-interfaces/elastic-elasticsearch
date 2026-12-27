public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesNodeBufferPool: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var totalCapacity: String?
        public var totalCapacityInBytes: Int64?
        public var used: String?
        public var usedInBytes: Int64?

        public init(count: Int64? = nil, totalCapacity: String? = nil, totalCapacityInBytes: Int64? = nil, used: String? = nil, usedInBytes: Int64? = nil) {
            self.count = count
            self.totalCapacity = totalCapacity
            self.totalCapacityInBytes = totalCapacityInBytes
            self.used = used
            self.usedInBytes = usedInBytes
        }
    }
}
