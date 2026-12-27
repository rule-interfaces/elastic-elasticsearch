public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoDistanceSort: Hashable, Sendable, JSON.Coded {
        public var mode: Elastic.Elasticsearch.GeoDistanceSort.Mode?
        public var distanceType: Elastic.Elasticsearch.GeoDistanceSort.DistanceType?
        public var ignoreUnmapped: Bool?
        public var order: Elastic.Elasticsearch.GeoDistanceSort.Order?
        public var unit: Elastic.Elasticsearch.GeoDistanceSort.Unit?
        public var nested: Elastic.Elasticsearch.NestedSortValue?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.GeoDistanceSort.Additional]

        public init(
            mode: Elastic.Elasticsearch.GeoDistanceSort.Mode? = nil,
            distanceType: Elastic.Elasticsearch.GeoDistanceSort.DistanceType? = nil,
            ignoreUnmapped: Bool? = nil,
            order: Elastic.Elasticsearch.GeoDistanceSort.Order? = nil,
            unit: Elastic.Elasticsearch.GeoDistanceSort.Unit? = nil,
            nested: Elastic.Elasticsearch.NestedSortValue? = nil,
            additional: [String: Elastic.Elasticsearch.GeoDistanceSort.Additional] = [:]
        ) {
            self.mode = mode
            self.distanceType = distanceType
            self.ignoreUnmapped = ignoreUnmapped
            self.order = order
            self.unit = unit
            self.nested = nested
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "avg": .avg
            case "median": .median
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .max: "max"
        case .sum: "sum"
        case .avg: "avg"
        case .median: "median"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort.DistanceType {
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

extension Elastic.Elasticsearch.GeoDistanceSort.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "ft": .ft
            case "yd": .yd
            case "mi": .mi
            case "nmi": .nmi
            case "km": .km
            case "m": .m
            case "cm": .cm
            case "mm": .mm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .ft: "ft"
        case .yd: "yd"
        case .mi: "mi"
        case .nmi: "nmi"
        case .km: "km"
        case .m: "m"
        case .cm: "cm"
        case .mm: "mm"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort.Additional {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject || json.isArray || json.isString { return .any(try Elastic.Elasticsearch.GeoLocation.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.GeoLocation.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.GeoLocation.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.GeoLocation.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case sum
        case avg
        case median
        case other(String)
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort {
    public enum DistanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arc
        case plane
        case other(String)
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case ft
        case yd
        case mi
        case nmi
        case km
        case m
        case cm
        case mm
        case other(String)
    }
}

extension Elastic.Elasticsearch.GeoDistanceSort {
    public enum Additional: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.GeoLocation)
        indirect case list([Elastic.Elasticsearch.GeoLocation])
        case other(JSON)
    }
}
