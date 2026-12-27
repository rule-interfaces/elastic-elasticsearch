import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoPolygonQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var validationMethod: Elastic.Elasticsearch.QueryDslGeoPolygonQuery.ValidationMethod?
        public var ignoreUnmapped: Bool?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.QueryDslGeoPolygonPoints]

        public init(
            boost: Double? = nil,
            name: String? = nil,
            validationMethod: Elastic.Elasticsearch.QueryDslGeoPolygonQuery.ValidationMethod? = nil,
            ignoreUnmapped: Bool? = nil,
            additional: [String: Elastic.Elasticsearch.QueryDslGeoPolygonPoints] = [:]
        ) {
            self.boost = boost
            self.name = name
            self.validationMethod = validationMethod
            self.ignoreUnmapped = ignoreUnmapped
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoPolygonQuery.ValidationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "coerce": .coerce
            case "ignore_malformed": .ignoreMalformed
            case "strict": .strict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .coerce: "coerce"
        case .ignoreMalformed: "ignore_malformed"
        case .strict: "strict"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoPolygonQuery {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coerce
        case ignoreMalformed
        case strict
        case other(String)
    }
}
