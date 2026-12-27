import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoDistanceQuery: Hashable, Sendable, JSON.Coded {
        public var distance: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var distanceType: Elastic.Elasticsearch.QueryDslGeoDistanceQuery.DistanceType?
        public var validationMethod: Elastic.Elasticsearch.QueryDslGeoDistanceQuery.ValidationMethod?
        public var ignoreUnmapped: Bool?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.GeoLocation]

        public init(
            distance: String,
            boost: Double? = nil,
            name: String? = nil,
            distanceType: Elastic.Elasticsearch.QueryDslGeoDistanceQuery.DistanceType? = nil,
            validationMethod: Elastic.Elasticsearch.QueryDslGeoDistanceQuery.ValidationMethod? = nil,
            ignoreUnmapped: Bool? = nil,
            additional: [String: Elastic.Elasticsearch.GeoLocation] = [:]
        ) {
            self.distance = distance
            self.boost = boost
            self.name = name
            self.distanceType = distanceType
            self.validationMethod = validationMethod
            self.ignoreUnmapped = ignoreUnmapped
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoDistanceQuery.DistanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arc": .arc
            case "plane": .plane
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arc: "arc"
        case .plane: "plane"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoDistanceQuery.ValidationMethod {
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

extension Elastic.Elasticsearch.QueryDslGeoDistanceQuery {
    public enum DistanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arc
        case plane
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslGeoDistanceQuery {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coerce
        case ignoreMalformed
        case strict
        case other(String)
    }
}
