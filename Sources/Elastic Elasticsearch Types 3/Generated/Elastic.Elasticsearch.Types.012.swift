import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlDatasetMapping: Hashable, Sendable, JSON.Coded {
        public var dynamic: Elastic.Elasticsearch.EsqlDatasetMapping.Dynamic?
        public var properties: [String: Elastic.Elasticsearch.EsqlDatasetFieldMapping]?
        @Named("_id")
        public var id: Elastic.Elasticsearch.EsqlIdPath?

        public init(
            dynamic: Elastic.Elasticsearch.EsqlDatasetMapping.Dynamic? = nil,
            properties: [String: Elastic.Elasticsearch.EsqlDatasetFieldMapping]? = nil,
            id: Elastic.Elasticsearch.EsqlIdPath? = nil
        ) {
            self.dynamic = dynamic
            self.properties = properties
            self.id = id
        }
    }
}

extension Elastic.Elasticsearch.EsqlDatasetMapping.Dynamic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.EsqlDatasetMapping {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
