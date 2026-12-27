public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRulesQueryRuleCriteria: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.TypeValue
        public var metadata: String?
        public var values: [JSON]?

        public init(type: Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.TypeValue, metadata: String? = nil, values: [JSON]? = nil) {
            self.type = type
            self.metadata = metadata
            self.values = values
        }
    }
}

extension Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "exact": .exact
            case "fuzzy": .fuzzy
            case "prefix": .prefix
            case "suffix": .suffix
            case "contains": .contains
            case "lt": .lt
            case "lte": .lte
            case "gt": .gt
            case "gte": .gte
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .exact: "exact"
        case .fuzzy: "fuzzy"
        case .prefix: "prefix"
        case .suffix: "suffix"
        case .contains: "contains"
        case .lt: "lt"
        case .lte: "lte"
        case .gt: "gt"
        case .gte: "gte"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryRulesQueryRuleCriteria {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case exact
        case fuzzy
        case prefix
        case suffix
        case contains
        case lt
        case lte
        case gt
        case gte
        case always
        case other(String)
    }
}
