public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesStats: Hashable, Sendable, JSON.Coded {
        public var adaptiveSelection: [String: Elastic.Elasticsearch.NodesAdaptiveSelection]?
        public var allocations: Elastic.Elasticsearch.NodesAllocations?
        public var breakers: [String: Elastic.Elasticsearch.NodesBreaker]?
        public var fs: Elastic.Elasticsearch.NodesFileSystem?
        public var host: String?
        public var http: Elastic.Elasticsearch.NodesHttp?
        public var ingest: Elastic.Elasticsearch.NodesIngest?
        public var ip: Elastic.Elasticsearch.NodesStats.Ip?
        public var jvm: Elastic.Elasticsearch.NodesJvm?
        public var name: String?
        public var os: Elastic.Elasticsearch.NodesOperatingSystem?
        public var process: Elastic.Elasticsearch.NodesProcess?
        public var roles: [Elastic.Elasticsearch.NodesStats.Roles]?
        public var script: Elastic.Elasticsearch.NodesScripting?
        public var scriptCache: [String: Elastic.Elasticsearch.NodesStats.ScriptCache]?
        public var threadPool: [String: Elastic.Elasticsearch.NodesThreadCount]?
        public var timestamp: Int64?
        public var transport: Elastic.Elasticsearch.NodesTransport?
        public var transportAddress: String?
        public var attributes: [String: String]?
        public var discovery: Elastic.Elasticsearch.NodesDiscovery?
        public var indexingPressure: Elastic.Elasticsearch.NodesIndexingPressure?
        public var indices: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsShardStats>?
        public var repositories: [String: Elastic.Elasticsearch.NodesRepositorySnapshotStats]?

        @inline(never)
        public init(
            adaptiveSelection: [String: Elastic.Elasticsearch.NodesAdaptiveSelection]? = nil,
            allocations: Elastic.Elasticsearch.NodesAllocations? = nil,
            breakers: [String: Elastic.Elasticsearch.NodesBreaker]? = nil,
            fs: Elastic.Elasticsearch.NodesFileSystem? = nil,
            host: String? = nil,
            http: Elastic.Elasticsearch.NodesHttp? = nil,
            ingest: Elastic.Elasticsearch.NodesIngest? = nil,
            ip: Elastic.Elasticsearch.NodesStats.Ip? = nil,
            jvm: Elastic.Elasticsearch.NodesJvm? = nil,
            name: String? = nil,
            os: Elastic.Elasticsearch.NodesOperatingSystem? = nil,
            process: Elastic.Elasticsearch.NodesProcess? = nil,
            roles: [Elastic.Elasticsearch.NodesStats.Roles]? = nil,
            script: Elastic.Elasticsearch.NodesScripting? = nil,
            scriptCache: [String: Elastic.Elasticsearch.NodesStats.ScriptCache]? = nil,
            threadPool: [String: Elastic.Elasticsearch.NodesThreadCount]? = nil,
            timestamp: Int64? = nil,
            transport: Elastic.Elasticsearch.NodesTransport? = nil,
            transportAddress: String? = nil,
            attributes: [String: String]? = nil,
            discovery: Elastic.Elasticsearch.NodesDiscovery? = nil,
            indexingPressure: Elastic.Elasticsearch.NodesIndexingPressure? = nil,
            indices: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsShardStats>? = nil,
            repositories: [String: Elastic.Elasticsearch.NodesRepositorySnapshotStats]? = nil
        ) {
            self.adaptiveSelection = adaptiveSelection
            self.allocations = allocations
            self.breakers = breakers
            self.fs = fs
            self.host = host
            self.http = http
            self.ingest = ingest
            self.ip = ip
            self.jvm = jvm
            self.name = name
            self.os = os
            self.process = process
            self.roles = roles
            self.script = script
            self.scriptCache = scriptCache
            self.threadPool = threadPool
            self.timestamp = timestamp
            self.transport = transport
            self.transportAddress = transportAddress
            self.attributes = attributes
            self.discovery = discovery
            self.indexingPressure = indexingPressure
            self.indices = indices
            self.repositories = repositories
        }
    }
}

extension Elastic.Elasticsearch.NodesStats.Ip {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesStats.Roles {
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

extension Elastic.Elasticsearch.NodesStats.ScriptCache {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .nodesScriptCache(try Elastic.Elasticsearch.NodesScriptCache.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.NodesScriptCache.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .nodesScriptCache(let value): try Elastic.Elasticsearch.NodesScriptCache.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.NodesScriptCache.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesStats {
    public enum Ip: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.NodesStats {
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

extension Elastic.Elasticsearch.NodesStats {
    public enum ScriptCache: Hashable, Sendable, JSON.Coded {
        indirect case nodesScriptCache(Elastic.Elasticsearch.NodesScriptCache)
        indirect case list([Elastic.Elasticsearch.NodesScriptCache])
        case other(JSON)
    }
}
