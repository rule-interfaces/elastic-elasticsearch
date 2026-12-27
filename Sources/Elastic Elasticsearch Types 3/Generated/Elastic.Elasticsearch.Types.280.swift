public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorIncludedInValidation: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.ConnectorIncludedInValidation.TypeValue
        public var constraint: [Elastic.Elasticsearch.ScalarValue]

        public init(constraint: [Elastic.Elasticsearch.ScalarValue]) {
            self.constraint = constraint
            self.type = .includedIn
        }

        private init(type: Elastic.Elasticsearch.ConnectorIncludedInValidation.TypeValue, constraint: [Elastic.Elasticsearch.ScalarValue]) {
            self.type = type
            self.constraint = constraint
        }
    }
}

extension Elastic.Elasticsearch.ConnectorIncludedInValidation.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ConnectorIncludedInValidation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case includedIn = "included_in"
    }
}
