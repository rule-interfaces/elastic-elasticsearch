public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorLessThanValidation: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.ConnectorLessThanValidation.TypeValue
        public var constraint: Double

        public init(constraint: Double) {
            self.constraint = constraint
            self.type = .lessThan
        }

        private init(type: Elastic.Elasticsearch.ConnectorLessThanValidation.TypeValue, constraint: Double) {
            self.type = type
            self.constraint = constraint
        }
    }
}

extension Elastic.Elasticsearch.ConnectorLessThanValidation.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ConnectorLessThanValidation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lessThan = "less_than"
    }
}
