public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelAssignment: Hashable, Sendable, JSON.Coded {
        public var assignmentState: Elastic.Elasticsearch.MlTrainedModelAssignment.AssignmentState
        public var routingTable: [String: Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingTable]
        public var startTime: Elastic.Elasticsearch.DateTime
        public var taskParameters: Elastic.Elasticsearch.MlTrainedModelAssignmentTaskParameters
        public var adaptiveAllocations: Elastic.Elasticsearch.MlTrainedModelAssignment.AdaptiveAllocations?
        public var maxAssignedAllocations: Int64?
        public var reason: String?

        public init(
            assignmentState: Elastic.Elasticsearch.MlTrainedModelAssignment.AssignmentState,
            routingTable: [String: Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingTable],
            startTime: Elastic.Elasticsearch.DateTime,
            taskParameters: Elastic.Elasticsearch.MlTrainedModelAssignmentTaskParameters,
            adaptiveAllocations: Elastic.Elasticsearch.MlTrainedModelAssignment.AdaptiveAllocations? = nil,
            maxAssignedAllocations: Int64? = nil,
            reason: String? = nil
        ) {
            self.assignmentState = assignmentState
            self.routingTable = routingTable
            self.startTime = startTime
            self.taskParameters = taskParameters
            self.adaptiveAllocations = adaptiveAllocations
            self.maxAssignedAllocations = maxAssignedAllocations
            self.reason = reason
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelAssignment.AdaptiveAllocations {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["enabled"]) {
                    return .mlAdaptiveAllocationsSettings(try Elastic.Elasticsearch.MlAdaptiveAllocationsSettings.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mlAdaptiveAllocationsSettings(let value): try Elastic.Elasticsearch.MlAdaptiveAllocationsSettings.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MlTrainedModelAssignment.AssignmentState {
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

extension Elastic.Elasticsearch.MlTrainedModelAssignment {
    public enum AdaptiveAllocations: Hashable, Sendable, JSON.Coded {
        indirect case mlAdaptiveAllocationsSettings(Elastic.Elasticsearch.MlAdaptiveAllocationsSettings)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MlTrainedModelAssignment {
    public enum AssignmentState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case starting
        case stopping
        case failed
        case other(String)
    }
}
