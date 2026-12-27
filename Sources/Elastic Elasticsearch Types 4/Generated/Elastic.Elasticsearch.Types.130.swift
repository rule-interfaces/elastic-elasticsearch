import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoBoundingBoxQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var type: Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery.TypeValue?
        public var validationMethod: Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery.ValidationMethod?
        public var ignoreUnmapped: Bool?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.GeoBounds]

        public init(
            boost: Double? = nil,
            name: String? = nil,
            type: Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery.TypeValue? = nil,
            validationMethod: Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery.ValidationMethod? = nil,
            ignoreUnmapped: Bool? = nil,
            additional: [String: Elastic.Elasticsearch.GeoBounds] = [:]
        ) {
            self.boost = boost
            self.name = name
            self.type = type
            self.validationMethod = validationMethod
            self.ignoreUnmapped = ignoreUnmapped
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "memory": .memory
            case "indexed": .indexed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memory: "memory"
        case .indexed: "indexed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery.ValidationMethod {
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

extension Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memory
        case indexed
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coerce
        case ignoreMalformed
        case strict
        case other(String)
    }
}
