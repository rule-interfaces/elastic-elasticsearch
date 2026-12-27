public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainAllocationStore: Hashable, Sendable, JSON.Coded {
        public var allocationId: String
        public var found: Bool
        public var inSync: Bool
        public var matchingSizeInBytes: Int64
        public var matchingSyncId: Bool
        public var storeException: String

        public init(allocationId: String, found: Bool, inSync: Bool, matchingSizeInBytes: Int64, matchingSyncId: Bool, storeException: String) {
            self.allocationId = allocationId
            self.found = found
            self.inSync = inSync
            self.matchingSizeInBytes = matchingSizeInBytes
            self.matchingSyncId = matchingSyncId
            self.storeException = storeException
        }
    }
}
