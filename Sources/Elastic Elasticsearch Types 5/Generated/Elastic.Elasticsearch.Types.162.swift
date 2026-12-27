public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestConvertProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var type: Elastic.Elasticsearch.IngestConvertProcessor.TypeValue
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ignoreMissing: Bool?
        public var targetField: String?

        public init(
            field: String,
            type: Elastic.Elasticsearch.IngestConvertProcessor.TypeValue,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ignoreMissing: Bool? = nil,
            targetField: String? = nil
        ) {
            self.field = field
            self.type = type
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ignoreMissing = ignoreMissing
            self.targetField = targetField
        }
    }
}

extension Elastic.Elasticsearch.IngestConvertProcessor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "integer": .integer
            case "long": .long
            case "double": .double
            case "float": .float
            case "boolean": .boolean
            case "ip": .ip
            case "string": .string
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .integer: "integer"
        case .long: "long"
        case .double: "double"
        case .float: "float"
        case .boolean: "boolean"
        case .ip: "ip"
        case .string: "string"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestConvertProcessor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integer
        case long
        case double
        case float
        case boolean
        case ip
        case string
        case auto
        case other(String)
    }
}
