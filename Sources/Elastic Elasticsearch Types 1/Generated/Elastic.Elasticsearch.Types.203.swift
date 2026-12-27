public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterHealthShardHealthStats: Hashable, Sendable, JSON.Coded {
        public var activeShards: Int64
        public var initializingShards: Int64
        public var primaryActive: Bool
        public var relocatingShards: Int64
        public var status: Elastic.Elasticsearch.ClusterHealthShardHealthStats.Status
        public var unassignedShards: Int64
        public var unassignedPrimaryShards: Int64

        public init(
            activeShards: Int64,
            initializingShards: Int64,
            primaryActive: Bool,
            relocatingShards: Int64,
            status: Elastic.Elasticsearch.ClusterHealthShardHealthStats.Status,
            unassignedShards: Int64,
            unassignedPrimaryShards: Int64
        ) {
            self.activeShards = activeShards
            self.initializingShards = initializingShards
            self.primaryActive = primaryActive
            self.relocatingShards = relocatingShards
            self.status = status
            self.unassignedShards = unassignedShards
            self.unassignedPrimaryShards = unassignedPrimaryShards
        }
    }
}

extension Elastic.Elasticsearch.ClusterHealthShardHealthStats.Status {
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

extension Elastic.Elasticsearch.ClusterHealthShardHealthStats {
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
