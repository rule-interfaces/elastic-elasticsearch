public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJobBlocked: Hashable, Sendable, JSON.Coded {
        public var reason: Elastic.Elasticsearch.MlJobBlocked.Reason
        public var taskId: String?

        public init(reason: Elastic.Elasticsearch.MlJobBlocked.Reason, taskId: String? = nil) {
            self.reason = reason
            self.taskId = taskId
        }
    }
}

extension Elastic.Elasticsearch.MlJobBlocked.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delete": .delete
            case "reset": .reset
            case "revert": .revert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delete: "delete"
        case .reset: "reset"
        case .revert: "revert"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlJobBlocked {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case reset
        case revert
        case other(String)
    }
}
