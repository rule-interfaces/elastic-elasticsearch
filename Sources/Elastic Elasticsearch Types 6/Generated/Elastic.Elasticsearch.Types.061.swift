public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRoleTemplate: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.Script
        public var format: Elastic.Elasticsearch.SecurityRoleTemplate.Format?

        public init(template: Elastic.Elasticsearch.Script, format: Elastic.Elasticsearch.SecurityRoleTemplate.Format? = nil) {
            self.template = template
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.SecurityRoleTemplate.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SecurityRoleTemplate {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case json
        case other(String)
    }
}
