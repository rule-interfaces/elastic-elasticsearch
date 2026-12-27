public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoDistanceAggregation: Hashable, Sendable, JSON.Coded {
        public var distanceType: Elastic.Elasticsearch.AggregationsGeoDistanceAggregation.DistanceType?
        public var field: String?
        public var origin: Elastic.Elasticsearch.GeoLocation?
        public var ranges: [Elastic.Elasticsearch.AggregationsAggregationRange]?
        public var unit: Elastic.Elasticsearch.AggregationsGeoDistanceAggregation.Unit?

        public init(
            distanceType: Elastic.Elasticsearch.AggregationsGeoDistanceAggregation.DistanceType? = nil,
            field: String? = nil,
            origin: Elastic.Elasticsearch.GeoLocation? = nil,
            ranges: [Elastic.Elasticsearch.AggregationsAggregationRange]? = nil,
            unit: Elastic.Elasticsearch.AggregationsGeoDistanceAggregation.Unit? = nil
        ) {
            self.distanceType = distanceType
            self.field = field
            self.origin = origin
            self.ranges = ranges
            self.unit = unit
        }
    }
}

extension Elastic.Elasticsearch.AggregationsGeoDistanceAggregation.DistanceType {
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

extension Elastic.Elasticsearch.AggregationsGeoDistanceAggregation.Unit {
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

extension Elastic.Elasticsearch.AggregationsGeoDistanceAggregation {
    public enum DistanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arc
        case plane
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsGeoDistanceAggregation {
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
