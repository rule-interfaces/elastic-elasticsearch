public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts1.Cluster.Allocation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explain: Explain.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/allocation/explain"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_cluster/allocation/explain"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: String?
        public var shard: Int64?
        public var primary: Bool?
        public var currentNode: String?
        public var includeDiskInfo: Bool?
        public var includeYesDecisions: Bool?
        public var masterTimeout: String?

        public init(
            index: String? = nil,
            shard: Int64? = nil,
            primary: Bool? = nil,
            currentNode: String? = nil,
            includeDiskInfo: Bool? = nil,
            includeYesDecisions: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.index = index
            self.shard = shard
            self.primary = primary
            self.currentNode = currentNode
            self.includeDiskInfo = includeDiskInfo
            self.includeYesDecisions = includeYesDecisions
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var shard: Int64?
        public var primary: Bool?
        public var currentNode: String?

        public init(index: String? = nil, shard: Int64? = nil, primary: Bool? = nil, currentNode: String? = nil) {
            self.index = index
            self.shard = shard
            self.primary = primary
            self.currentNode = currentNode
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var index: String?
        public var shard: Int64?
        public var primary: Bool?
        public var currentNode: String?
        public var includeDiskInfo: Bool?
        public var includeYesDecisions: Bool?
        public var masterTimeout: String?

        public init(
            index: String? = nil,
            shard: Int64? = nil,
            primary: Bool? = nil,
            currentNode: String? = nil,
            includeDiskInfo: Bool? = nil,
            includeYesDecisions: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.index = index
            self.shard = shard
            self.primary = primary
            self.currentNode = currentNode
            self.includeDiskInfo = includeDiskInfo
            self.includeYesDecisions = includeYesDecisions
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var shard: Int64?
        public var primary: Bool?
        public var currentNode: String?

        public init(index: String? = nil, shard: Int64? = nil, primary: Bool? = nil, currentNode: String? = nil) {
            self.index = index
            self.shard = shard
            self.primary = primary
            self.currentNode = currentNode
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var currentState: String
        public var index: String
        public var primary: Bool
        public var shard: Int64
        public var allocateExplanation: String?
        public var allocationDelay: Elastic.Elasticsearch.Duration?
        public var allocationDelayInMillis: Int64?
        public var canAllocate: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanAllocate?
        public var canMoveToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanMoveToOtherNode?
        public var canRebalanceCluster: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRebalanceCluster?
        public var canRebalanceClusterDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]?
        public var canRebalanceToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRebalanceToOtherNode?
        public var canRemainDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]?
        public var canRemainOnCurrentNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRemainOnCurrentNode?
        public var clusterInfo: Elastic.Elasticsearch.ClusterAllocationExplainClusterInfo?
        public var configuredDelay: Elastic.Elasticsearch.Duration?
        public var configuredDelayInMillis: Int64?
        public var currentNode: Elastic.Elasticsearch.ClusterAllocationExplainCurrentNode?
        public var moveExplanation: String?
        public var nodeAllocationDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation]?
        public var rebalanceExplanation: String?
        public var remainingDelay: Elastic.Elasticsearch.Duration?
        public var remainingDelayInMillis: Int64?
        public var unassignedInfo: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation?
        public var note: String?

        public init(
            currentState: String,
            index: String,
            primary: Bool,
            shard: Int64,
            allocateExplanation: String? = nil,
            allocationDelay: Elastic.Elasticsearch.Duration? = nil,
            allocationDelayInMillis: Int64? = nil,
            canAllocate: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanAllocate? = nil,
            canMoveToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanMoveToOtherNode? = nil,
            canRebalanceCluster: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRebalanceCluster? = nil,
            canRebalanceClusterDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]? = nil,
            canRebalanceToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRebalanceToOtherNode? = nil,
            canRemainDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]? = nil,
            canRemainOnCurrentNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRemainOnCurrentNode? = nil,
            clusterInfo: Elastic.Elasticsearch.ClusterAllocationExplainClusterInfo? = nil,
            configuredDelay: Elastic.Elasticsearch.Duration? = nil,
            configuredDelayInMillis: Int64? = nil,
            currentNode: Elastic.Elasticsearch.ClusterAllocationExplainCurrentNode? = nil,
            moveExplanation: String? = nil,
            nodeAllocationDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation]? = nil,
            rebalanceExplanation: String? = nil,
            remainingDelay: Elastic.Elasticsearch.Duration? = nil,
            remainingDelayInMillis: Int64? = nil,
            unassignedInfo: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation? = nil,
            note: String? = nil
        ) {
            self.currentState = currentState
            self.index = index
            self.primary = primary
            self.shard = shard
            self.allocateExplanation = allocateExplanation
            self.allocationDelay = allocationDelay
            self.allocationDelayInMillis = allocationDelayInMillis
            self.canAllocate = canAllocate
            self.canMoveToOtherNode = canMoveToOtherNode
            self.canRebalanceCluster = canRebalanceCluster
            self.canRebalanceClusterDecisions = canRebalanceClusterDecisions
            self.canRebalanceToOtherNode = canRebalanceToOtherNode
            self.canRemainDecisions = canRemainDecisions
            self.canRemainOnCurrentNode = canRemainOnCurrentNode
            self.clusterInfo = clusterInfo
            self.configuredDelay = configuredDelay
            self.configuredDelayInMillis = configuredDelayInMillis
            self.currentNode = currentNode
            self.moveExplanation = moveExplanation
            self.nodeAllocationDecisions = nodeAllocationDecisions
            self.rebalanceExplanation = rebalanceExplanation
            self.remainingDelay = remainingDelay
            self.remainingDelayInMillis = remainingDelayInMillis
            self.unassignedInfo = unassignedInfo
            self.note = note
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var currentState: String
        public var index: String
        public var primary: Bool
        public var shard: Int64
        public var allocateExplanation: String?
        public var allocationDelay: Elastic.Elasticsearch.Duration?
        public var allocationDelayInMillis: Int64?
        public var canAllocate: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanAllocate?
        public var canMoveToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanMoveToOtherNode?
        public var canRebalanceCluster: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRebalanceCluster?
        public var canRebalanceClusterDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]?
        public var canRebalanceToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRebalanceToOtherNode?
        public var canRemainDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]?
        public var canRemainOnCurrentNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRemainOnCurrentNode?
        public var clusterInfo: Elastic.Elasticsearch.ClusterAllocationExplainClusterInfo?
        public var configuredDelay: Elastic.Elasticsearch.Duration?
        public var configuredDelayInMillis: Int64?
        public var currentNode: Elastic.Elasticsearch.ClusterAllocationExplainCurrentNode?
        public var moveExplanation: String?
        public var nodeAllocationDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation]?
        public var rebalanceExplanation: String?
        public var remainingDelay: Elastic.Elasticsearch.Duration?
        public var remainingDelayInMillis: Int64?
        public var unassignedInfo: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation?
        public var note: String?

        public init(
            currentState: String,
            index: String,
            primary: Bool,
            shard: Int64,
            allocateExplanation: String? = nil,
            allocationDelay: Elastic.Elasticsearch.Duration? = nil,
            allocationDelayInMillis: Int64? = nil,
            canAllocate: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanAllocate? = nil,
            canMoveToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanMoveToOtherNode? = nil,
            canRebalanceCluster: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRebalanceCluster? = nil,
            canRebalanceClusterDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]? = nil,
            canRebalanceToOtherNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRebalanceToOtherNode? = nil,
            canRemainDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision]? = nil,
            canRemainOnCurrentNode: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRemainOnCurrentNode? = nil,
            clusterInfo: Elastic.Elasticsearch.ClusterAllocationExplainClusterInfo? = nil,
            configuredDelay: Elastic.Elasticsearch.Duration? = nil,
            configuredDelayInMillis: Int64? = nil,
            currentNode: Elastic.Elasticsearch.ClusterAllocationExplainCurrentNode? = nil,
            moveExplanation: String? = nil,
            nodeAllocationDecisions: [Elastic.Elasticsearch.ClusterAllocationExplainNodeAllocationExplanation]? = nil,
            rebalanceExplanation: String? = nil,
            remainingDelay: Elastic.Elasticsearch.Duration? = nil,
            remainingDelayInMillis: Int64? = nil,
            unassignedInfo: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation? = nil,
            note: String? = nil
        ) {
            self.currentState = currentState
            self.index = index
            self.primary = primary
            self.shard = shard
            self.allocateExplanation = allocateExplanation
            self.allocationDelay = allocationDelay
            self.allocationDelayInMillis = allocationDelayInMillis
            self.canAllocate = canAllocate
            self.canMoveToOtherNode = canMoveToOtherNode
            self.canRebalanceCluster = canRebalanceCluster
            self.canRebalanceClusterDecisions = canRebalanceClusterDecisions
            self.canRebalanceToOtherNode = canRebalanceToOtherNode
            self.canRemainDecisions = canRemainDecisions
            self.canRemainOnCurrentNode = canRemainOnCurrentNode
            self.clusterInfo = clusterInfo
            self.configuredDelay = configuredDelay
            self.configuredDelayInMillis = configuredDelayInMillis
            self.currentNode = currentNode
            self.moveExplanation = moveExplanation
            self.nodeAllocationDecisions = nodeAllocationDecisions
            self.rebalanceExplanation = rebalanceExplanation
            self.remainingDelay = remainingDelay
            self.remainingDelayInMillis = remainingDelayInMillis
            self.unassignedInfo = unassignedInfo
            self.note = note
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanAllocate {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanMoveToOtherNode {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRebalanceCluster {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRebalanceToOtherNode {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get.CanRemainOnCurrentNode {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get {
    public enum CanAllocate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get {
    public enum CanMoveToOtherNode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get {
    public enum CanRebalanceCluster: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get {
    public enum CanRebalanceToOtherNode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get {
    public enum CanRemainOnCurrentNode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanAllocate {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanMoveToOtherNode {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRebalanceCluster {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRebalanceToOtherNode {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction.CanRemainOnCurrentNode {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction {
    public enum CanAllocate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction {
    public enum CanMoveToOtherNode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction {
    public enum CanRebalanceCluster: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction {
    public enum CanRebalanceToOtherNode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction {
    public enum CanRemainOnCurrentNode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
