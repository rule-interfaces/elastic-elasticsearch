public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelDeploymentStats: Hashable, Sendable, JSON.Coded {
        public var deploymentId: String
        public var modelId: String
        public var nodes: [Elastic.Elasticsearch.MlTrainedModelDeploymentNodesStats]
        public var peakThroughputPerMinute: Int64
        public var priority: Elastic.Elasticsearch.MlTrainedModelDeploymentStats.Priority
        public var startTime: Int64
        public var adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings?
        public var allocationStatus: Elastic.Elasticsearch.MlTrainedModelDeploymentAllocationStatus?
        public var cacheSize: Elastic.Elasticsearch.ByteSize?
        public var errorCount: Int64?
        public var inferenceCount: Int64?
        public var numberOfAllocations: Int64?
        public var queueCapacity: Int64?
        public var rejectedExecutionCount: Int64?
        public var reason: String?
        public var state: Elastic.Elasticsearch.MlTrainedModelDeploymentStats.State?
        public var threadsPerAllocation: Int64?
        public var timeoutCount: Int64?

        public init(
            deploymentId: String,
            modelId: String,
            nodes: [Elastic.Elasticsearch.MlTrainedModelDeploymentNodesStats],
            peakThroughputPerMinute: Int64,
            priority: Elastic.Elasticsearch.MlTrainedModelDeploymentStats.Priority,
            startTime: Int64,
            adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings? = nil,
            allocationStatus: Elastic.Elasticsearch.MlTrainedModelDeploymentAllocationStatus? = nil,
            cacheSize: Elastic.Elasticsearch.ByteSize? = nil,
            errorCount: Int64? = nil,
            inferenceCount: Int64? = nil,
            numberOfAllocations: Int64? = nil,
            queueCapacity: Int64? = nil,
            rejectedExecutionCount: Int64? = nil,
            reason: String? = nil,
            state: Elastic.Elasticsearch.MlTrainedModelDeploymentStats.State? = nil,
            threadsPerAllocation: Int64? = nil,
            timeoutCount: Int64? = nil
        ) {
            self.deploymentId = deploymentId
            self.modelId = modelId
            self.nodes = nodes
            self.peakThroughputPerMinute = peakThroughputPerMinute
            self.priority = priority
            self.startTime = startTime
            self.adaptiveAllocations = adaptiveAllocations
            self.allocationStatus = allocationStatus
            self.cacheSize = cacheSize
            self.errorCount = errorCount
            self.inferenceCount = inferenceCount
            self.numberOfAllocations = numberOfAllocations
            self.queueCapacity = queueCapacity
            self.rejectedExecutionCount = rejectedExecutionCount
            self.reason = reason
            self.state = state
            self.threadsPerAllocation = threadsPerAllocation
            self.timeoutCount = timeoutCount
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelDeploymentStats.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelDeploymentStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "starting": .starting
            case "stopping": .stopping
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .starting: "starting"
        case .stopping: "stopping"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelDeploymentStats {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case low
        case other(String)
    }
}

extension Elastic.Elasticsearch.MlTrainedModelDeploymentStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case starting
        case stopping
        case failed
        case other(String)
    }
}
