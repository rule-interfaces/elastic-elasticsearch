public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFilteringRulesValidation: Hashable, Sendable, JSON.Coded {
        public var errors: [Elastic.Elasticsearch.ConnectorFilteringValidation]
        public var state: Elastic.Elasticsearch.ConnectorFilteringRulesValidation.State

        public init(errors: [Elastic.Elasticsearch.ConnectorFilteringValidation], state: Elastic.Elasticsearch.ConnectorFilteringRulesValidation.State) {
            self.errors = errors
            self.state = state
        }
    }
}

extension Elastic.Elasticsearch.ConnectorFilteringRulesValidation.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "edited": .edited
            case "invalid": .invalid
            case "valid": .valid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .edited: "edited"
        case .invalid: "invalid"
        case .valid: "valid"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ConnectorFilteringRulesValidation {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case edited
        case invalid
        case valid
        case other(String)
    }
}
