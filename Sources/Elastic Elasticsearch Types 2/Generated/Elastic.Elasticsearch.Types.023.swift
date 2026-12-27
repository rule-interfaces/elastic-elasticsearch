public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainUnassignedInformation: Hashable, Sendable, JSON.Coded {
        public var at: Elastic.Elasticsearch.DateTime
        public var reason: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation.Reason
        public var lastAllocationStatus: String?
        public var details: String?
        public var failedAllocationAttempts: Int64?
        public var delayed: Bool?
        public var allocationStatus: String?

        public init(
            at: Elastic.Elasticsearch.DateTime,
            reason: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation.Reason,
            lastAllocationStatus: String? = nil,
            details: String? = nil,
            failedAllocationAttempts: Int64? = nil,
            delayed: Bool? = nil,
            allocationStatus: String? = nil
        ) {
            self.at = at
            self.reason = reason
            self.lastAllocationStatus = lastAllocationStatus
            self.details = details
            self.failedAllocationAttempts = failedAllocationAttempts
            self.delayed = delayed
            self.allocationStatus = allocationStatus
        }
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX_CREATED": .indexCreated
            case "CLUSTER_RECOVERED": .clusterRecovered
            case "INDEX_REOPENED": .indexReopened
            case "DANGLING_INDEX_IMPORTED": .danglingIndexImported
            case "NEW_INDEX_RESTORED": .newIndexRestored
            case "EXISTING_INDEX_RESTORED": .existingIndexRestored
            case "REPLICA_ADDED": .replicaAdded
            case "ALLOCATION_FAILED": .allocationFailed
            case "NODE_LEFT": .nodeLeft
            case "REROUTE_CANCELLED": .rerouteCancelled
            case "REINITIALIZED": .reinitialized
            case "REALLOCATED_REPLICA": .reallocatedReplica
            case "PRIMARY_FAILED": .primaryFailed
            case "FORCED_EMPTY_PRIMARY": .forcedEmptyPrimary
            case "MANUAL_ALLOCATION": .manualAllocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexCreated: "INDEX_CREATED"
        case .clusterRecovered: "CLUSTER_RECOVERED"
        case .indexReopened: "INDEX_REOPENED"
        case .danglingIndexImported: "DANGLING_INDEX_IMPORTED"
        case .newIndexRestored: "NEW_INDEX_RESTORED"
        case .existingIndexRestored: "EXISTING_INDEX_RESTORED"
        case .replicaAdded: "REPLICA_ADDED"
        case .allocationFailed: "ALLOCATION_FAILED"
        case .nodeLeft: "NODE_LEFT"
        case .rerouteCancelled: "REROUTE_CANCELLED"
        case .reinitialized: "REINITIALIZED"
        case .reallocatedReplica: "REALLOCATED_REPLICA"
        case .primaryFailed: "PRIMARY_FAILED"
        case .forcedEmptyPrimary: "FORCED_EMPTY_PRIMARY"
        case .manualAllocation: "MANUAL_ALLOCATION"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexCreated
        case clusterRecovered
        case indexReopened
        case danglingIndexImported
        case newIndexRestored
        case existingIndexRestored
        case replicaAdded
        case allocationFailed
        case nodeLeft
        case rerouteCancelled
        case reinitialized
        case reallocatedReplica
        case primaryFailed
        case forcedEmptyPrimary
        case manualAllocation
        case other(String)
    }
}
