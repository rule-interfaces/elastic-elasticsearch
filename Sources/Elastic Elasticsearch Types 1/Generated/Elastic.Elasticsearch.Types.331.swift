public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardsTotalStats: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64

        public init(totalCount: Int64) {
            self.totalCount = totalCount
        }
    }
}
