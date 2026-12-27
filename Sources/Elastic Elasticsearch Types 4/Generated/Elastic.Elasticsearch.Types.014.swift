public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterHealthHealthResponseBody: Hashable, Sendable, JSON.Coded {
        public var activePrimaryShards: Int64
        public var activeShards: Int64
        public var activeShardsPercentAsNumber: Double
        public var clusterName: String
        public var delayedUnassignedShards: Int64
        public var initializingShards: Int64
        public var numberOfDataNodes: Int64
        public var numberOfInFlightFetch: Int64
        public var numberOfNodes: Int64
        public var numberOfPendingTasks: Int64
        public var relocatingShards: Int64
        public var status: Elastic.Elasticsearch.ClusterHealthHealthResponseBody.Status
        public var taskMaxWaitingInQueueMillis: Int64
        public var timedOut: Bool
        public var unassignedPrimaryShards: Int64
        public var unassignedShards: Int64
        public var activeShardsPercent: String?
        public var indices: [String: Elastic.Elasticsearch.ClusterHealthIndexHealthStats]?
        public var taskMaxWaitingInQueue: Elastic.Elasticsearch.Duration?

        public init(
            activePrimaryShards: Int64,
            activeShards: Int64,
            activeShardsPercentAsNumber: Double,
            clusterName: String,
            delayedUnassignedShards: Int64,
            initializingShards: Int64,
            numberOfDataNodes: Int64,
            numberOfInFlightFetch: Int64,
            numberOfNodes: Int64,
            numberOfPendingTasks: Int64,
            relocatingShards: Int64,
            status: Elastic.Elasticsearch.ClusterHealthHealthResponseBody.Status,
            taskMaxWaitingInQueueMillis: Int64,
            timedOut: Bool,
            unassignedPrimaryShards: Int64,
            unassignedShards: Int64,
            activeShardsPercent: String? = nil,
            indices: [String: Elastic.Elasticsearch.ClusterHealthIndexHealthStats]? = nil,
            taskMaxWaitingInQueue: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.activePrimaryShards = activePrimaryShards
            self.activeShards = activeShards
            self.activeShardsPercentAsNumber = activeShardsPercentAsNumber
            self.clusterName = clusterName
            self.delayedUnassignedShards = delayedUnassignedShards
            self.initializingShards = initializingShards
            self.numberOfDataNodes = numberOfDataNodes
            self.numberOfInFlightFetch = numberOfInFlightFetch
            self.numberOfNodes = numberOfNodes
            self.numberOfPendingTasks = numberOfPendingTasks
            self.relocatingShards = relocatingShards
            self.status = status
            self.taskMaxWaitingInQueueMillis = taskMaxWaitingInQueueMillis
            self.timedOut = timedOut
            self.unassignedPrimaryShards = unassignedPrimaryShards
            self.unassignedShards = unassignedShards
            self.activeShardsPercent = activeShardsPercent
            self.indices = indices
            self.taskMaxWaitingInQueue = taskMaxWaitingInQueue
        }
    }
}

extension Elastic.Elasticsearch.ClusterHealthHealthResponseBody.Status {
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

extension Elastic.Elasticsearch.ClusterHealthHealthResponseBody {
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
