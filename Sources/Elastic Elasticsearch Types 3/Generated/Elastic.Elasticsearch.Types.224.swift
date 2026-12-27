public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDetectionRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Elastic.Elasticsearch.MlDetectionRule.Actions]?
        public var conditions: [Elastic.Elasticsearch.MlRuleCondition]?
        public var scope: [String: Elastic.Elasticsearch.MlFilterRef]?

        public init(
            actions: [Elastic.Elasticsearch.MlDetectionRule.Actions]? = nil,
            conditions: [Elastic.Elasticsearch.MlRuleCondition]? = nil,
            scope: [String: Elastic.Elasticsearch.MlFilterRef]? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.scope = scope
        }
    }
}

extension Elastic.Elasticsearch.MlDetectionRule.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "skip_result": .skipResult
            case "skip_model_update": .skipModelUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipResult: "skip_result"
        case .skipModelUpdate: "skip_model_update"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlDetectionRule {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipResult
        case skipModelUpdate
        case other(String)
    }
}
