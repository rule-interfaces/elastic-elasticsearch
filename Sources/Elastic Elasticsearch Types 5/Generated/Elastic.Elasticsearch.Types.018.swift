import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsStatsResponseBase: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var clusterUuid: String
        public var indices: Elastic.Elasticsearch.ClusterStatsClusterIndices
        public var nodes: Elastic.Elasticsearch.ClusterStatsClusterNodes
        public var repositories: [String: [String: Int64]]
        public var snapshots: Elastic.Elasticsearch.ClusterStatsClusterSnapshotStats
        public var timestamp: Int64
        public var ccs: Elastic.Elasticsearch.ClusterStatsCCSStats
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics?
        public var status: Elastic.Elasticsearch.ClusterStatsStatsResponseBase.Status?

        @inline(never)
        public init(
            clusterName: String,
            clusterUuid: String,
            indices: Elastic.Elasticsearch.ClusterStatsClusterIndices,
            nodes: Elastic.Elasticsearch.ClusterStatsClusterNodes,
            repositories: [String: [String: Int64]],
            snapshots: Elastic.Elasticsearch.ClusterStatsClusterSnapshotStats,
            timestamp: Int64,
            ccs: Elastic.Elasticsearch.ClusterStatsCCSStats,
            nodes2: Elastic.Elasticsearch.NodeStatistics? = nil,
            status: Elastic.Elasticsearch.ClusterStatsStatsResponseBase.Status? = nil
        ) {
            self.clusterName = clusterName
            self.clusterUuid = clusterUuid
            self.indices = indices
            self.nodes = nodes
            self.repositories = repositories
            self.snapshots = snapshots
            self.timestamp = timestamp
            self.ccs = ccs
            self.nodes2 = nodes2
            self.status = status
        }
    }
}

extension Elastic.Elasticsearch.ClusterStatsStatsResponseBase.Status {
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

extension Elastic.Elasticsearch.ClusterStatsStatsResponseBase {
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
