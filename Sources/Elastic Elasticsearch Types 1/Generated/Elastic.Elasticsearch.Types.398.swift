public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrdinalFieldStats: Hashable, Sendable, JSON.Coded {
        public var buildTimeInMillis: Int64
        public var shardMaxValueCount: Int64
        public var buildTime: String?

        public init(buildTimeInMillis: Int64, shardMaxValueCount: Int64, buildTime: String? = nil) {
            self.buildTimeInMillis = buildTimeInMillis
            self.shardMaxValueCount = shardMaxValueCount
            self.buildTime = buildTime
        }
    }
}
