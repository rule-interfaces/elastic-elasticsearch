public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlRuleCondition: Hashable, Sendable, JSON.Coded {
        public var appliesTo: Elastic.Elasticsearch.MlRuleCondition.AppliesTo
        public var `operator`: Elastic.Elasticsearch.MlRuleCondition.Operator
        public var value: Double

        public init(appliesTo: Elastic.Elasticsearch.MlRuleCondition.AppliesTo, operator: Elastic.Elasticsearch.MlRuleCondition.Operator, value: Double) {
            self.appliesTo = appliesTo
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Elastic.Elasticsearch.MlRuleCondition.AppliesTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actual": .actual
            case "typical": .typical
            case "diff_from_typical": .diffFromTypical
            case "time": .time
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actual: "actual"
        case .typical: "typical"
        case .diffFromTypical: "diff_from_typical"
        case .time: "time"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlRuleCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlRuleCondition {
    public enum AppliesTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actual
        case typical
        case diffFromTypical
        case time
        case other(String)
    }
}

extension Elastic.Elasticsearch.MlRuleCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}
