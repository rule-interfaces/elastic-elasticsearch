public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsSparseVectorStats: Hashable, Sendable, JSON.Coded {
        public var valueCount: Int64

        public init(valueCount: Int64) {
            self.valueCount = valueCount
        }
    }
}
