public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsRepositoryStatsShards: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var complete: Int64
        public var incomplete: Int64
        public var states: [String: Int64]

        public init(total: Int64, complete: Int64, incomplete: Int64, states: [String: Int64]) {
            self.total = total
            self.complete = complete
            self.incomplete = incomplete
            self.states = states
        }
    }
}
