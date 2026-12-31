public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorGreaterThanValidation: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.ConnectorGreaterThanValidation.TypeValue
        public var constraint: Double

        public init(constraint: Double) {
            self.constraint = constraint
            self.type = .greaterThan
        }

        private init(type: Elastic.Elasticsearch.ConnectorGreaterThanValidation.TypeValue, constraint: Double) {
            self.type = type
            self.constraint = constraint
        }
    }
}

extension Elastic.Elasticsearch.ConnectorGreaterThanValidation.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ConnectorGreaterThanValidation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case greaterThan = "greater_than"
    }
}
