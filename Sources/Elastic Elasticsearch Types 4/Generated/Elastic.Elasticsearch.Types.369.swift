public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoDecayFunction: Hashable, Sendable, JSON.Coded {
        public var multiValueMode: Elastic.Elasticsearch.QueryDslGeoDecayFunction.MultiValueMode?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.QueryDslGeoDecayFunction.Additional]

        public init(multiValueMode: Elastic.Elasticsearch.QueryDslGeoDecayFunction.MultiValueMode? = nil, additional: [String: Elastic.Elasticsearch.QueryDslGeoDecayFunction.Additional] = [:]) {
            self.multiValueMode = multiValueMode
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoDecayFunction.MultiValueMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "max": .max
            case "avg": .avg
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .max: "max"
        case .avg: "avg"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoDecayFunction {
    public enum MultiValueMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case avg
        case sum
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslGeoDecayFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Additional: Hashable, Sendable, JSON.Coded {
        public var decay: Double?
        public var offset: String?
        public var scale: String?
        public var origin: Elastic.Elasticsearch.GeoLocation?

        public init(decay: Double? = nil, offset: String? = nil, scale: String? = nil, origin: Elastic.Elasticsearch.GeoLocation? = nil) {
            self.decay = decay
            self.offset = offset
            self.scale = scale
            self.origin = origin
        }
    }
}
