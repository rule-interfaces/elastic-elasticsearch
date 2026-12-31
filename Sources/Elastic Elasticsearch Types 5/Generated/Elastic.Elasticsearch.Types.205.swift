public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfo: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]
        public var buildFlavor: String
        public var buildHash: String
        public var buildType: String
        public var componentVersions: [String: Int64]
        public var host: String
        public var indexVersion: Int64
        public var ip: String
        public var name: String
        public var roles: [Elastic.Elasticsearch.NodesInfoNodeInfo.Roles]
        public var transportAddress: String
        public var transportVersion: Int64
        public var version: String
        public var http: Elastic.Elasticsearch.NodesInfoNodeInfoHttp?
        public var jvm: Elastic.Elasticsearch.NodesInfoNodeJvmInfo?
        public var os: Elastic.Elasticsearch.NodesInfoNodeOperatingSystemInfo?
        public var plugins: [Elastic.Elasticsearch.PluginStats]?
        public var process: Elastic.Elasticsearch.NodesInfoNodeProcessInfo?
        public var settings: Elastic.Elasticsearch.NodesInfoNodeInfoSettings?
        public var threadPool: [String: Elastic.Elasticsearch.NodesInfoNodeThreadPoolInfo]?
        public var totalIndexingBuffer: Int64?
        public var totalIndexingBufferInBytes: Elastic.Elasticsearch.ByteSize?
        public var transport: Elastic.Elasticsearch.NodesInfoNodeInfoTransport?
        public var modules: [Elastic.Elasticsearch.PluginStats]?
        public var ingest: Elastic.Elasticsearch.NodesInfoNodeInfoIngest?
        public var aggregations: [String: Elastic.Elasticsearch.NodesInfoNodeInfoAggregation]?
        public var remoteClusterServer: Elastic.Elasticsearch.NodesInfoRemoveClusterServer?

        @inline(never)
        public init(
            attributes: [String: String],
            buildFlavor: String,
            buildHash: String,
            buildType: String,
            componentVersions: [String: Int64],
            host: String,
            indexVersion: Int64,
            ip: String,
            name: String,
            roles: [Elastic.Elasticsearch.NodesInfoNodeInfo.Roles],
            transportAddress: String,
            transportVersion: Int64,
            version: String,
            http: Elastic.Elasticsearch.NodesInfoNodeInfoHttp? = nil,
            jvm: Elastic.Elasticsearch.NodesInfoNodeJvmInfo? = nil,
            os: Elastic.Elasticsearch.NodesInfoNodeOperatingSystemInfo? = nil,
            plugins: [Elastic.Elasticsearch.PluginStats]? = nil,
            process: Elastic.Elasticsearch.NodesInfoNodeProcessInfo? = nil,
            settings: Elastic.Elasticsearch.NodesInfoNodeInfoSettings? = nil,
            threadPool: [String: Elastic.Elasticsearch.NodesInfoNodeThreadPoolInfo]? = nil,
            totalIndexingBuffer: Int64? = nil,
            totalIndexingBufferInBytes: Elastic.Elasticsearch.ByteSize? = nil,
            transport: Elastic.Elasticsearch.NodesInfoNodeInfoTransport? = nil,
            modules: [Elastic.Elasticsearch.PluginStats]? = nil,
            ingest: Elastic.Elasticsearch.NodesInfoNodeInfoIngest? = nil,
            aggregations: [String: Elastic.Elasticsearch.NodesInfoNodeInfoAggregation]? = nil,
            remoteClusterServer: Elastic.Elasticsearch.NodesInfoRemoveClusterServer? = nil
        ) {
            self.attributes = attributes
            self.buildFlavor = buildFlavor
            self.buildHash = buildHash
            self.buildType = buildType
            self.componentVersions = componentVersions
            self.host = host
            self.indexVersion = indexVersion
            self.ip = ip
            self.name = name
            self.roles = roles
            self.transportAddress = transportAddress
            self.transportVersion = transportVersion
            self.version = version
            self.http = http
            self.jvm = jvm
            self.os = os
            self.plugins = plugins
            self.process = process
            self.settings = settings
            self.threadPool = threadPool
            self.totalIndexingBuffer = totalIndexingBuffer
            self.totalIndexingBufferInBytes = totalIndexingBufferInBytes
            self.transport = transport
            self.modules = modules
            self.ingest = ingest
            self.aggregations = aggregations
            self.remoteClusterServer = remoteClusterServer
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfo.Roles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "master": .master
            case "data": .data
            case "data_cold": .dataCold
            case "data_content": .dataContent
            case "data_frozen": .dataFrozen
            case "data_hot": .dataHot
            case "data_warm": .dataWarm
            case "client": .client
            case "ingest": .ingest
            case "ml": .ml
            case "voting_only": .votingOnly
            case "transform": .transform
            case "remote_cluster_client": .remoteClusterClient
            case "coordinating_only": .coordinatingOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .master: "master"
        case .data: "data"
        case .dataCold: "data_cold"
        case .dataContent: "data_content"
        case .dataFrozen: "data_frozen"
        case .dataHot: "data_hot"
        case .dataWarm: "data_warm"
        case .client: "client"
        case .ingest: "ingest"
        case .ml: "ml"
        case .votingOnly: "voting_only"
        case .transform: "transform"
        case .remoteClusterClient: "remote_cluster_client"
        case .coordinatingOnly: "coordinating_only"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfo {
    public enum Roles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case master
        case data
        case dataCold
        case dataContent
        case dataFrozen
        case dataHot
        case dataWarm
        case client
        case ingest
        case ml
        case votingOnly
        case transform
        case remoteClusterClient
        case coordinatingOnly
        case other(String)
    }
}
