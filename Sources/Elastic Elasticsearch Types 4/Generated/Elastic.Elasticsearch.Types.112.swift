public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateByQueryRethrottleUpdateByQueryRethrottleNode: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]
        public var host: String
        public var ip: String
        public var name: String
        public var transportAddress: String
        public var tasks: [String: Elastic.Elasticsearch.TasksTaskInfo]
        public var roles: [Elastic.Elasticsearch.UpdateByQueryRethrottleUpdateByQueryRethrottleNode.Roles]?

        public init(
            attributes: [String: String],
            host: String,
            ip: String,
            name: String,
            transportAddress: String,
            tasks: [String: Elastic.Elasticsearch.TasksTaskInfo],
            roles: [Elastic.Elasticsearch.UpdateByQueryRethrottleUpdateByQueryRethrottleNode.Roles]? = nil
        ) {
            self.attributes = attributes
            self.host = host
            self.ip = ip
            self.name = name
            self.transportAddress = transportAddress
            self.tasks = tasks
            self.roles = roles
        }
    }
}

extension Elastic.Elasticsearch.UpdateByQueryRethrottleUpdateByQueryRethrottleNode.Roles {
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

extension Elastic.Elasticsearch.UpdateByQueryRethrottleUpdateByQueryRethrottleNode {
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
