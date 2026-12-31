public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterNetworkTypes: Hashable, Sendable, JSON.Coded {
        public var httpTypes: [String: Int64]
        public var transportTypes: [String: Int64]

        public init(httpTypes: [String: Int64], transportTypes: [String: Int64]) {
            self.httpTypes = httpTypes
            self.transportTypes = transportTypes
        }
    }
}
