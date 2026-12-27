public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorListTypeValidation: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.ConnectorListTypeValidation.TypeValue
        public var constraint: String

        public init(constraint: String) {
            self.constraint = constraint
            self.type = .listType
        }

        private init(type: Elastic.Elasticsearch.ConnectorListTypeValidation.TypeValue, constraint: String) {
            self.type = type
            self.constraint = constraint
        }
    }
}

extension Elastic.Elasticsearch.ConnectorListTypeValidation.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ConnectorListTypeValidation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listType = "list_type"
    }
}
