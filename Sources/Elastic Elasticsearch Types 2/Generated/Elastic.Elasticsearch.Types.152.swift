public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRemoteInfoClusterRemoteSniffInfo: Hashable, Sendable, JSON.Coded {
        public let mode: Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo.Mode
        public var connected: Bool
        public var maxConnectionsPerCluster: Int64
        public var numNodesConnected: Int64
        public var initialConnectTimeout: Elastic.Elasticsearch.Duration
        public var skipUnavailable: Bool
        public var seeds: [String]

        public init(connected: Bool, maxConnectionsPerCluster: Int64, numNodesConnected: Int64, initialConnectTimeout: Elastic.Elasticsearch.Duration, skipUnavailable: Bool, seeds: [String]) {
            self.connected = connected
            self.maxConnectionsPerCluster = maxConnectionsPerCluster
            self.numNodesConnected = numNodesConnected
            self.initialConnectTimeout = initialConnectTimeout
            self.skipUnavailable = skipUnavailable
            self.seeds = seeds
            self.mode = .sniff
        }

        private init(
            mode: Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo.Mode,
            connected: Bool,
            maxConnectionsPerCluster: Int64,
            numNodesConnected: Int64,
            initialConnectTimeout: Elastic.Elasticsearch.Duration,
            skipUnavailable: Bool,
            seeds: [String]
        ) {
            self.mode = mode
            self.connected = connected
            self.maxConnectionsPerCluster = maxConnectionsPerCluster
            self.numNodesConnected = numNodesConnected
            self.initialConnectTimeout = initialConnectTimeout
            self.skipUnavailable = skipUnavailable
            self.seeds = seeds
        }
    }
}

extension Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo.Mode {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sniff
    }
}
