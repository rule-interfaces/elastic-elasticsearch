public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCompositeGeoTileGridAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missingBucket: Bool?
        public var missingOrder: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.MissingOrder?
        public var script: Elastic.Elasticsearch.Script?
        public var valueType: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.ValueType?
        public var order: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.Order?
        public var precision: Int64?
        public var bounds: Elastic.Elasticsearch.GeoBounds?

        public init(
            field: String? = nil,
            missingBucket: Bool? = nil,
            missingOrder: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.MissingOrder? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            valueType: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.ValueType? = nil,
            order: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.Order? = nil,
            precision: Int64? = nil,
            bounds: Elastic.Elasticsearch.GeoBounds? = nil
        ) {
            self.field = field
            self.missingBucket = missingBucket
            self.missingOrder = missingOrder
            self.script = script
            self.valueType = valueType
            self.order = order
            self.precision = precision
            self.bounds = bounds
        }
    }
}

extension Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.MissingOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first": .first
            case "last": .last
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "first"
        case .last: "last"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "long": .long
            case "double": .double
            case "number": .number
            case "date": .date
            case "date_nanos": .dateNanos
            case "ip": .ip
            case "numeric": .numeric
            case "geo_point": .geoPoint
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .long: "long"
        case .double: "double"
        case .number: "number"
        case .date: "date"
        case .dateNanos: "date_nanos"
        case .ip: "ip"
        case .numeric: "numeric"
        case .geoPoint: "geo_point"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation.Order {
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

extension Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation {
    public enum MissingOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case last
        case `default`
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case long
        case double
        case number
        case date
        case dateNanos
        case ip
        case numeric
        case geoPoint
        case boolean
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
