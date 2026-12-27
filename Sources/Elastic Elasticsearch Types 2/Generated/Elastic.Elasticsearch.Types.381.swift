public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesJvmClasses: Hashable, Sendable, JSON.Coded {
        public var currentLoadedCount: Int64?
        public var totalLoadedCount: Int64?
        public var totalUnloadedCount: Int64?

        public init(currentLoadedCount: Int64? = nil, totalLoadedCount: Int64? = nil, totalUnloadedCount: Int64? = nil) {
            self.currentLoadedCount = currentLoadedCount
            self.totalLoadedCount = totalLoadedCount
            self.totalUnloadedCount = totalUnloadedCount
        }
    }
}
