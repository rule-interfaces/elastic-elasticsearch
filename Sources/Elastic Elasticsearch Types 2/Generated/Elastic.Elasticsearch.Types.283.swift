public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelDeploymentAllocationStatus: Hashable, Sendable, JSON.Coded {
        public var allocationCount: Int64
        public var state: Elastic.Elasticsearch.MlTrainedModelDeploymentAllocationStatus.State
        public var targetAllocationCount: Int64

        public init(allocationCount: Int64, state: Elastic.Elasticsearch.MlTrainedModelDeploymentAllocationStatus.State, targetAllocationCount: Int64) {
            self.allocationCount = allocationCount
            self.state = state
            self.targetAllocationCount = targetAllocationCount
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelDeploymentAllocationStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "starting": .starting
            case "fully_allocated": .fullyAllocated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .starting: "starting"
        case .fullyAllocated: "fully_allocated"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelDeploymentAllocationStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case starting
        case fullyAllocated
        case other(String)
    }
}
