public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRemoteInfoClusterRemoteProxyInfo: Hashable, Sendable, JSON.Coded {
        public let mode: Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo.Mode
        public var connected: Bool
        public var initialConnectTimeout: Elastic.Elasticsearch.Duration
        public var skipUnavailable: Bool
        public var proxyAddress: String
        public var serverName: String
        public var numProxySocketsConnected: Int64
        public var maxProxySocketConnections: Int64
        public var clusterCredentials: String?

        public init(
            connected: Bool,
            initialConnectTimeout: Elastic.Elasticsearch.Duration,
            skipUnavailable: Bool,
            proxyAddress: String,
            serverName: String,
            numProxySocketsConnected: Int64,
            maxProxySocketConnections: Int64,
            clusterCredentials: String? = nil
        ) {
            self.connected = connected
            self.initialConnectTimeout = initialConnectTimeout
            self.skipUnavailable = skipUnavailable
            self.proxyAddress = proxyAddress
            self.serverName = serverName
            self.numProxySocketsConnected = numProxySocketsConnected
            self.maxProxySocketConnections = maxProxySocketConnections
            self.clusterCredentials = clusterCredentials
            self.mode = .proxy
        }

        private init(
            mode: Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo.Mode,
            connected: Bool,
            initialConnectTimeout: Elastic.Elasticsearch.Duration,
            skipUnavailable: Bool,
            proxyAddress: String,
            serverName: String,
            numProxySocketsConnected: Int64,
            maxProxySocketConnections: Int64,
            clusterCredentials: String?
        ) {
            self.mode = mode
            self.connected = connected
            self.initialConnectTimeout = initialConnectTimeout
            self.skipUnavailable = skipUnavailable
            self.proxyAddress = proxyAddress
            self.serverName = serverName
            self.numProxySocketsConnected = numProxySocketsConnected
            self.maxProxySocketConnections = maxProxySocketConnections
            self.clusterCredentials = clusterCredentials
        }
    }
}

extension Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo.Mode {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case proxy
    }
}
