public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorRegexValidation: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.ConnectorRegexValidation.TypeValue
        public var constraint: String

        public init(constraint: String) {
            self.constraint = constraint
            self.type = .regex
        }

        private init(type: Elastic.Elasticsearch.ConnectorRegexValidation.TypeValue, constraint: String) {
            self.type = type
            self.constraint = constraint
        }
    }
}

extension Elastic.Elasticsearch.ConnectorRegexValidation.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ConnectorRegexValidation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}
