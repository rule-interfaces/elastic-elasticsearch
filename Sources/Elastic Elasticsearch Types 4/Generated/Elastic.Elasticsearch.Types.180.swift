public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryShardRecovery: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var index: Elastic.Elasticsearch.IndicesRecoveryRecoveryIndexStatus
        public var primary: Bool
        public var source: Elastic.Elasticsearch.IndicesRecoveryRecoveryOrigin
        public var stage: Elastic.Elasticsearch.IndicesRecoveryShardRecovery.Stage
        public var startTimeInMillis: Int64
        public var target: Elastic.Elasticsearch.IndicesRecoveryRecoveryOrigin
        public var totalTimeInMillis: Int64
        public var translog: Elastic.Elasticsearch.IndicesRecoveryTranslogStatus
        public var type: Elastic.Elasticsearch.IndicesRecoveryShardRecovery.TypeValue
        public var verifyIndex: Elastic.Elasticsearch.IndicesRecoveryVerifyIndex
        public var localRetries: Int64?
        public var priority: Elastic.Elasticsearch.IndicesRecoveryShardRecovery.Priority?
        public var gate: String?
        public var blockedForMillis: Int64?
        public var start: Elastic.Elasticsearch.IndicesRecoveryRecoveryStartStatus?
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var stopTime: Elastic.Elasticsearch.DateTime?
        public var stopTimeInMillis: Int64?
        public var totalTime: Elastic.Elasticsearch.Duration?

        @inline(never)
        public init(
            id: Int64,
            index: Elastic.Elasticsearch.IndicesRecoveryRecoveryIndexStatus,
            primary: Bool,
            source: Elastic.Elasticsearch.IndicesRecoveryRecoveryOrigin,
            stage: Elastic.Elasticsearch.IndicesRecoveryShardRecovery.Stage,
            startTimeInMillis: Int64,
            target: Elastic.Elasticsearch.IndicesRecoveryRecoveryOrigin,
            totalTimeInMillis: Int64,
            translog: Elastic.Elasticsearch.IndicesRecoveryTranslogStatus,
            type: Elastic.Elasticsearch.IndicesRecoveryShardRecovery.TypeValue,
            verifyIndex: Elastic.Elasticsearch.IndicesRecoveryVerifyIndex,
            localRetries: Int64? = nil,
            priority: Elastic.Elasticsearch.IndicesRecoveryShardRecovery.Priority? = nil,
            gate: String? = nil,
            blockedForMillis: Int64? = nil,
            start: Elastic.Elasticsearch.IndicesRecoveryRecoveryStartStatus? = nil,
            startTime: Elastic.Elasticsearch.DateTime? = nil,
            stopTime: Elastic.Elasticsearch.DateTime? = nil,
            stopTimeInMillis: Int64? = nil,
            totalTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.id = id
            self.index = index
            self.primary = primary
            self.source = source
            self.stage = stage
            self.startTimeInMillis = startTimeInMillis
            self.target = target
            self.totalTimeInMillis = totalTimeInMillis
            self.translog = translog
            self.type = type
            self.verifyIndex = verifyIndex
            self.localRetries = localRetries
            self.priority = priority
            self.gate = gate
            self.blockedForMillis = blockedForMillis
            self.start = start
            self.startTime = startTime
            self.stopTime = stopTime
            self.stopTimeInMillis = stopTimeInMillis
            self.totalTime = totalTime
        }
    }
}

extension Elastic.Elasticsearch.IndicesRecoveryShardRecovery.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "INIT": .`init`
            case "INDEX": .index
            case "VERIFY_INDEX": .verifyIndex
            case "TRANSLOG": .translog
            case "FINALIZE": .finalize
            case "DONE": .done
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .`init`: "INIT"
        case .index: "INDEX"
        case .verifyIndex: "VERIFY_INDEX"
        case .translog: "TRANSLOG"
        case .finalize: "FINALIZE"
        case .done: "DONE"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesRecoveryShardRecovery.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNASSIGNED_NEW_PRIMARY": .unassignedNewPrimary
            case "UNASSIGNED_UNEXPECTED": .unassignedUnexpected
            case "UNASSIGNED_EXPECTED": .unassignedExpected
            case "RELOCATION_CAN_REMAIN_NO": .relocationCanRemainNo
            case "RELOCATION_CAN_REMAIN_NOT_PREFERRED": .relocationCanRemainNotPreferred
            case "RELOCATE_REBALANCING": .relocateRebalancing
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unassignedNewPrimary: "UNASSIGNED_NEW_PRIMARY"
        case .unassignedUnexpected: "UNASSIGNED_UNEXPECTED"
        case .unassignedExpected: "UNASSIGNED_EXPECTED"
        case .relocationCanRemainNo: "RELOCATION_CAN_REMAIN_NO"
        case .relocationCanRemainNotPreferred: "RELOCATION_CAN_REMAIN_NOT_PREFERRED"
        case .relocateRebalancing: "RELOCATE_REBALANCING"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesRecoveryShardRecovery.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMPTY_STORE": .emptyStore
            case "EXISTING_STORE": .existingStore
            case "LOCAL_SHARDS": .localShards
            case "PEER": .peer
            case "SNAPSHOT": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emptyStore: "EMPTY_STORE"
        case .existingStore: "EXISTING_STORE"
        case .localShards: "LOCAL_SHARDS"
        case .peer: "PEER"
        case .snapshot: "SNAPSHOT"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesRecoveryShardRecovery {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case `init`
        case index
        case verifyIndex
        case translog
        case finalize
        case done
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesRecoveryShardRecovery {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unassignedNewPrimary
        case unassignedUnexpected
        case unassignedExpected
        case relocationCanRemainNo
        case relocationCanRemainNotPreferred
        case relocateRebalancing
        case unknown
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesRecoveryShardRecovery {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emptyStore
        case existingStore
        case localShards
        case peer
        case snapshot
        case other(String)
    }
}
