public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsWeightedAverageAggregation: Hashable, Sendable, JSON.Coded {
        public var format: String?
        public var value: Elastic.Elasticsearch.AggregationsWeightedAverageValue?
        public var valueType: Elastic.Elasticsearch.AggregationsWeightedAverageAggregation.ValueType?
        public var weight: Elastic.Elasticsearch.AggregationsWeightedAverageValue?

        public init(
            format: String? = nil,
            value: Elastic.Elasticsearch.AggregationsWeightedAverageValue? = nil,
            valueType: Elastic.Elasticsearch.AggregationsWeightedAverageAggregation.ValueType? = nil,
            weight: Elastic.Elasticsearch.AggregationsWeightedAverageValue? = nil
        ) {
            self.format = format
            self.value = value
            self.valueType = valueType
            self.weight = weight
        }
    }
}

extension Elastic.Elasticsearch.AggregationsWeightedAverageAggregation.ValueType {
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

extension Elastic.Elasticsearch.AggregationsWeightedAverageAggregation {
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
