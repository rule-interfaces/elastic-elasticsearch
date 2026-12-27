public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsSynonymsStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var indexCount: Int64

        public init(count: Int64, indexCount: Int64) {
            self.count = count
            self.indexCount = indexCount
        }
    }
}
