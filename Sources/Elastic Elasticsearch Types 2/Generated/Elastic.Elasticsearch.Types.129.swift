public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingCompositeSubField: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.MappingCompositeSubField.TypeValue

        public init(type: Elastic.Elasticsearch.MappingCompositeSubField.TypeValue) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.MappingCompositeSubField.TypeValue {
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

extension Elastic.Elasticsearch.MappingCompositeSubField {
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
