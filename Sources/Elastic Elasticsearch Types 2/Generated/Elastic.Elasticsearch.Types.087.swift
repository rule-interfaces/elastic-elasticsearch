public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSearchableSnapshots: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var indicesCount: Int64
        public var fullCopyIndicesCount: Int64?
        public var sharedCacheIndicesCount: Int64?

        public init(available: Bool, enabled: Bool, indicesCount: Int64, fullCopyIndicesCount: Int64? = nil, sharedCacheIndicesCount: Int64? = nil) {
            self.available = available
            self.enabled = enabled
            self.indicesCount = indicesCount
            self.fullCopyIndicesCount = fullCopyIndicesCount
            self.sharedCacheIndicesCount = sharedCacheIndicesCount
        }
    }
}
