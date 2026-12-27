public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelAssignmentTaskParameters: Hashable, Sendable, JSON.Coded {
        public var modelBytes: Elastic.Elasticsearch.ByteSize
        public var modelId: String
        public var deploymentId: String
        public var numberOfAllocations: Int64
        public var priority: Elastic.Elasticsearch.MlTrainedModelAssignmentTaskParameters.Priority
        public var perDeploymentMemoryBytes: Elastic.Elasticsearch.ByteSize
        public var perAllocationMemoryBytes: Elastic.Elasticsearch.ByteSize
        public var queueCapacity: Int64
        public var threadsPerAllocation: Int64
        public var cacheSize: Elastic.Elasticsearch.ByteSize?

        public init(
            modelBytes: Elastic.Elasticsearch.ByteSize,
            modelId: String,
            deploymentId: String,
            numberOfAllocations: Int64,
            priority: Elastic.Elasticsearch.MlTrainedModelAssignmentTaskParameters.Priority,
            perDeploymentMemoryBytes: Elastic.Elasticsearch.ByteSize,
            perAllocationMemoryBytes: Elastic.Elasticsearch.ByteSize,
            queueCapacity: Int64,
            threadsPerAllocation: Int64,
            cacheSize: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.modelBytes = modelBytes
            self.modelId = modelId
            self.deploymentId = deploymentId
            self.numberOfAllocations = numberOfAllocations
            self.priority = priority
            self.perDeploymentMemoryBytes = perDeploymentMemoryBytes
            self.perAllocationMemoryBytes = perAllocationMemoryBytes
            self.queueCapacity = queueCapacity
            self.threadsPerAllocation = threadsPerAllocation
            self.cacheSize = cacheSize
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelAssignmentTaskParameters.Priority {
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

extension Elastic.Elasticsearch.MlTrainedModelAssignmentTaskParameters {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case low
        case other(String)
    }
}
