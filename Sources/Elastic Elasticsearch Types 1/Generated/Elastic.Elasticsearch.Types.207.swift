public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsNodePackagingType: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var flavor: String
        public var type: String

        public init(count: Int64, flavor: String, type: String) {
            self.count = count
            self.flavor = flavor
            self.type = type
        }
    }
}
