public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultCondition: Hashable, Sendable, JSON.Coded {
        public var met: Bool
        public var status: Elastic.Elasticsearch.WatcherExecutionResultCondition.Status
        public var type: Elastic.Elasticsearch.WatcherExecutionResultCondition.TypeValue
        public var compare: Elastic.Elasticsearch.WatcherExecutionResultConditionResolved?
        public var arrayCompare: Elastic.Elasticsearch.WatcherExecutionResultConditionResolved?

        public init(
            met: Bool,
            status: Elastic.Elasticsearch.WatcherExecutionResultCondition.Status,
            type: Elastic.Elasticsearch.WatcherExecutionResultCondition.TypeValue,
            compare: Elastic.Elasticsearch.WatcherExecutionResultConditionResolved? = nil,
            arrayCompare: Elastic.Elasticsearch.WatcherExecutionResultConditionResolved? = nil
        ) {
            self.met = met
            self.status = status
            self.type = type
            self.compare = compare
            self.arrayCompare = arrayCompare
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultCondition.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultCondition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            case "script": .script
            case "compare": .compare
            case "array_compare": .arrayCompare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .script: "script"
        case .compare: "compare"
        case .arrayCompare: "array_compare"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultCondition {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultCondition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case script
        case compare
        case arrayCompare
        case other(String)
    }
}
