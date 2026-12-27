public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterHealthIndexHealthStats: Hashable, Sendable, JSON.Coded {
        public var activePrimaryShards: Int64
        public var activeShards: Int64
        public var initializingShards: Int64
        public var numberOfReplicas: Int64
        public var numberOfShards: Int64
        public var relocatingShards: Int64
        public var status: Elastic.Elasticsearch.ClusterHealthIndexHealthStats.Status
        public var unassignedShards: Int64
        public var unassignedPrimaryShards: Int64
        public var shards: [String: Elastic.Elasticsearch.ClusterHealthShardHealthStats]?

        public init(
            activePrimaryShards: Int64,
            activeShards: Int64,
            initializingShards: Int64,
            numberOfReplicas: Int64,
            numberOfShards: Int64,
            relocatingShards: Int64,
            status: Elastic.Elasticsearch.ClusterHealthIndexHealthStats.Status,
            unassignedShards: Int64,
            unassignedPrimaryShards: Int64,
            shards: [String: Elastic.Elasticsearch.ClusterHealthShardHealthStats]? = nil
        ) {
            self.activePrimaryShards = activePrimaryShards
            self.activeShards = activeShards
            self.initializingShards = initializingShards
            self.numberOfReplicas = numberOfReplicas
            self.numberOfShards = numberOfShards
            self.relocatingShards = relocatingShards
            self.status = status
            self.unassignedShards = unassignedShards
            self.unassignedPrimaryShards = unassignedPrimaryShards
            self.shards = shards
        }
    }
}

extension Elastic.Elasticsearch.ClusterHealthIndexHealthStats.Status {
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

extension Elastic.Elasticsearch.ClusterHealthIndexHealthStats {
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
