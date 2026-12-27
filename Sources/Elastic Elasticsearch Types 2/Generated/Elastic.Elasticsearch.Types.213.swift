public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageGpuNodeStats: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var memoryInBytes: Int64
        public var enabled: Bool
        public var indexBuildCount: Int64

        public init(type: String, memoryInBytes: Int64, enabled: Bool, indexBuildCount: Int64) {
            self.type = type
            self.memoryInBytes = memoryInBytes
            self.enabled = enabled
            self.indexBuildCount = indexBuildCount
        }
    }
}
