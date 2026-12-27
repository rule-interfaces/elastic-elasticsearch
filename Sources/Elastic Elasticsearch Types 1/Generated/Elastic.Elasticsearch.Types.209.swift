import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsRemoteClusterInfo: Hashable, Sendable, JSON.Coded {
        public var clusterUuid: String
        public var mode: String
        public var skipUnavailable: Bool
        @Named("transport.compress")
        public var transportCompress: String
        public var status: Elastic.Elasticsearch.ClusterStatsRemoteClusterInfo.Status
        public var version: [String]
        public var nodesCount: Int64
        public var shardsCount: Int64
        public var indicesCount: Int64
        public var indicesTotalSizeInBytes: Int64
        public var maxHeapInBytes: Int64
        public var memTotalInBytes: Int64
        public var indicesTotalSize: String?
        public var maxHeap: String?
        public var memTotal: String?

        public init(
            clusterUuid: String,
            mode: String,
            skipUnavailable: Bool,
            transportCompress: String,
            status: Elastic.Elasticsearch.ClusterStatsRemoteClusterInfo.Status,
            version: [String],
            nodesCount: Int64,
            shardsCount: Int64,
            indicesCount: Int64,
            indicesTotalSizeInBytes: Int64,
            maxHeapInBytes: Int64,
            memTotalInBytes: Int64,
            indicesTotalSize: String? = nil,
            maxHeap: String? = nil,
            memTotal: String? = nil
        ) {
            self.clusterUuid = clusterUuid
            self.mode = mode
            self.skipUnavailable = skipUnavailable
            self.transportCompress = transportCompress
            self.status = status
            self.version = version
            self.nodesCount = nodesCount
            self.shardsCount = shardsCount
            self.indicesCount = indicesCount
            self.indicesTotalSizeInBytes = indicesTotalSizeInBytes
            self.maxHeapInBytes = maxHeapInBytes
            self.memTotalInBytes = memTotalInBytes
            self.indicesTotalSize = indicesTotalSize
            self.maxHeap = maxHeap
            self.memTotal = memTotal
        }
    }
}

extension Elastic.Elasticsearch.ClusterStatsRemoteClusterInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "GREEN": .green2
            case "yellow": .yellow
            case "YELLOW": .yellow2
            case "red": .red
            case "RED": .red2
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .green2: "GREEN"
        case .yellow: "yellow"
        case .yellow2: "YELLOW"
        case .red: "red"
        case .red2: "RED"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ClusterStatsRemoteClusterInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case green2
        case yellow
        case yellow2
        case red
        case red2
        case unknown
        case unavailable
        case other(String)
    }
}
