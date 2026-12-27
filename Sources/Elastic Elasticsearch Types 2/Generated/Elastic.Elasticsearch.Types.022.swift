public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainNodeAllocationExplanation: Hashable, Sendable, JSON.Coded {
        public var nodeAttributes: [String: String]
        public var nodeDecision: Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation.NodeDecision
        public var nodeId: String
        public var nodeName: String
        public var roles: [Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation.Roles]
        public var transportAddress: String
        public var deciders: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]?
        public var store: Elastic.Elasticsearch.ClusterAllocationExplainAllocationStore?
        public var weightRanking: Int64?

        public init(
            nodeAttributes: [String: String],
            nodeDecision: Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation.NodeDecision,
            nodeId: String,
            nodeName: String,
            roles: [Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation.Roles],
            transportAddress: String,
            deciders: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]? = nil,
            store: Elastic.Elasticsearch.ClusterAllocationExplainAllocationStore? = nil,
            weightRanking: Int64? = nil
        ) {
            self.nodeAttributes = nodeAttributes
            self.nodeDecision = nodeDecision
            self.nodeId = nodeId
            self.nodeName = nodeName
            self.roles = roles
            self.transportAddress = transportAddress
            self.deciders = deciders
            self.store = store
            self.weightRanking = weightRanking
        }
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation.NodeDecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "no": .no
            case "worse_balance": .worseBalance
            case "throttled": .throttled
            case "awaiting_info": .awaitingInfo
            case "allocation_delayed": .allocationDelayed
            case "no_valid_shard_copy": .noValidShardCopy
            case "no_attempt": .noAttempt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .no: "no"
        case .worseBalance: "worse_balance"
        case .throttled: "throttled"
        case .awaitingInfo: "awaiting_info"
        case .allocationDelayed: "allocation_delayed"
        case .noValidShardCopy: "no_valid_shard_copy"
        case .noAttempt: "no_attempt"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation.Roles {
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

extension Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation {
    public enum NodeDecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case worseBalance
        case throttled
        case awaitingInfo
        case allocationDelayed
        case noValidShardCopy
        case noAttempt
        case other(String)
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation {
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
