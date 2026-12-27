public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingRuntimeField: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.MappingRuntimeField.TypeValue
        public var fields: [String: Elastic.Elasticsearch.MappingCompositeSubField]?
        public var fetchFields: [Elastic.Elasticsearch.MappingRuntimeFieldFetchFields]?
        public var format: String?
        public var inputField: String?
        public var targetField: String?
        public var targetIndex: String?
        public var script: Elastic.Elasticsearch.Script?
        public var onScriptError: Elastic.Elasticsearch.MappingRuntimeField.OnScriptError?

        public init(
            type: Elastic.Elasticsearch.MappingRuntimeField.TypeValue,
            fields: [String: Elastic.Elasticsearch.MappingCompositeSubField]? = nil,
            fetchFields: [Elastic.Elasticsearch.MappingRuntimeFieldFetchFields]? = nil,
            format: String? = nil,
            inputField: String? = nil,
            targetField: String? = nil,
            targetIndex: String? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            onScriptError: Elastic.Elasticsearch.MappingRuntimeField.OnScriptError? = nil
        ) {
            self.type = type
            self.fields = fields
            self.fetchFields = fetchFields
            self.format = format
            self.inputField = inputField
            self.targetField = targetField
            self.targetIndex = targetIndex
            self.script = script
            self.onScriptError = onScriptError
        }
    }
}

extension Elastic.Elasticsearch.MappingRuntimeField.OnScriptError {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "continue": .`continue`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .`continue`: "continue"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingRuntimeField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "composite": .composite
            case "date": .date
            case "double": .double
            case "geo_point": .geoPoint
            case "geo_shape": .geoShape
            case "ip": .ip
            case "keyword": .keyword
            case "long": .long
            case "lookup": .lookup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .composite: "composite"
        case .date: "date"
        case .double: "double"
        case .geoPoint: "geo_point"
        case .geoShape: "geo_shape"
        case .ip: "ip"
        case .keyword: "keyword"
        case .long: "long"
        case .lookup: "lookup"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingRuntimeField {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingRuntimeField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case composite
        case date
        case double
        case geoPoint
        case geoShape
        case ip
        case keyword
        case long
        case lookup
        case other(String)
    }
}
