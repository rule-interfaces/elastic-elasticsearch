public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum FieldSort: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.FieldSort.Full)
        indirect case choice(Elastic.Elasticsearch.FieldSort.Choice)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.FieldSort.Full.Mode {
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

extension Elastic.Elasticsearch.FieldSort.Full.Order {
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

extension Elastic.Elasticsearch.FieldSort.Full.UnmappedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "geo_point": .geoPoint
            case "geo_shape": .geoShape
            case "ip": .ip
            case "binary": .binary
            case "keyword": .keyword
            case "text": .text
            case "search_as_you_type": .searchAsYouType
            case "wildcard": .wildcard
            case "date": .date
            case "date_nanos": .dateNanos
            case "boolean": .boolean
            case "completion": .completion
            case "nested": .nested
            case "object": .object
            case "passthrough": .passthrough
            case "version": .version
            case "murmur3": .murmur3
            case "token_count": .tokenCount
            case "percolator": .percolator
            case "integer": .integer
            case "long": .long
            case "short": .short
            case "byte": .byte
            case "float": .float
            case "half_float": .halfFloat
            case "scaled_float": .scaledFloat
            case "double": .double
            case "integer_range": .integerRange
            case "float_range": .floatRange
            case "long_range": .longRange
            case "double_range": .doubleRange
            case "date_range": .dateRange
            case "ip_range": .ipRange
            case "alias": .alias
            case "join": .join
            case "rank_feature": .rankFeature
            case "rank_features": .rankFeatures
            case "flattened": .flattened
            case "shape": .shape
            case "histogram": .histogram
            case "constant_keyword": .constantKeyword
            case "counted_keyword": .countedKeyword
            case "aggregate_metric_double": .aggregateMetricDouble
            case "dense_vector": .denseVector
            case "semantic_text": .semanticText
            case "sparse_vector": .sparseVector
            case "match_only_text": .matchOnlyText
            case "icu_collation_keyword": .icuCollationKeyword
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .geoPoint: "geo_point"
        case .geoShape: "geo_shape"
        case .ip: "ip"
        case .binary: "binary"
        case .keyword: "keyword"
        case .text: "text"
        case .searchAsYouType: "search_as_you_type"
        case .wildcard: "wildcard"
        case .date: "date"
        case .dateNanos: "date_nanos"
        case .boolean: "boolean"
        case .completion: "completion"
        case .nested: "nested"
        case .object: "object"
        case .passthrough: "passthrough"
        case .version: "version"
        case .murmur3: "murmur3"
        case .tokenCount: "token_count"
        case .percolator: "percolator"
        case .integer: "integer"
        case .long: "long"
        case .short: "short"
        case .byte: "byte"
        case .float: "float"
        case .halfFloat: "half_float"
        case .scaledFloat: "scaled_float"
        case .double: "double"
        case .integerRange: "integer_range"
        case .floatRange: "float_range"
        case .longRange: "long_range"
        case .doubleRange: "double_range"
        case .dateRange: "date_range"
        case .ipRange: "ip_range"
        case .alias: "alias"
        case .join: "join"
        case .rankFeature: "rank_feature"
        case .rankFeatures: "rank_features"
        case .flattened: "flattened"
        case .shape: "shape"
        case .histogram: "histogram"
        case .constantKeyword: "constant_keyword"
        case .countedKeyword: "counted_keyword"
        case .aggregateMetricDouble: "aggregate_metric_double"
        case .denseVector: "dense_vector"
        case .semanticText: "semantic_text"
        case .sparseVector: "sparse_vector"
        case .matchOnlyText: "match_only_text"
        case .icuCollationKeyword: "icu_collation_keyword"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.FieldSort.Full.NumericType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "long": .long
            case "double": .double
            case "date": .date
            case "date_nanos": .dateNanos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .long: "long"
        case .double: "double"
        case .date: "date"
        case .dateNanos: "date_nanos"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.FieldSort.Full {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case sum
        case avg
        case median
        case other(String)
    }
}

extension Elastic.Elasticsearch.FieldSort.Full {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Elastic.Elasticsearch.FieldSort.Full {
    public enum UnmappedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case geoPoint
        case geoShape
        case ip
        case binary
        case keyword
        case text
        case searchAsYouType
        case wildcard
        case date
        case dateNanos
        case boolean
        case completion
        case nested
        case object
        case passthrough
        case version
        case murmur3
        case tokenCount
        case percolator
        case integer
        case long
        case short
        case byte
        case float
        case halfFloat
        case scaledFloat
        case double
        case integerRange
        case floatRange
        case longRange
        case doubleRange
        case dateRange
        case ipRange
        case alias
        case join
        case rankFeature
        case rankFeatures
        case flattened
        case shape
        case histogram
        case constantKeyword
        case countedKeyword
        case aggregateMetricDouble
        case denseVector
        case semanticText
        case sparseVector
        case matchOnlyText
        case icuCollationKeyword
        case other(String)
    }
}

extension Elastic.Elasticsearch.FieldSort.Full {
    public enum NumericType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case long
        case double
        case date
        case dateNanos
        case other(String)
    }
}

extension Elastic.Elasticsearch.FieldSort.Choice {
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

extension Elastic.Elasticsearch.FieldSort {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("asc"), .string("desc")].contains(json) { return .choice(try Elastic.Elasticsearch.FieldSort.Choice.coder.parse(json: json)) }
                if json.isObject { return .full(try Elastic.Elasticsearch.FieldSort.Full.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.FieldSort.Full.coder.json(value)
                case .choice(let value): try Elastic.Elasticsearch.FieldSort.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.FieldSort {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var mode: Elastic.Elasticsearch.FieldSort.Full.Mode?
        public var nested: Elastic.Elasticsearch.NestedSortValue?
        public var order: Elastic.Elasticsearch.FieldSort.Full.Order?
        public var unmappedType: Elastic.Elasticsearch.FieldSort.Full.UnmappedType?
        public var numericType: Elastic.Elasticsearch.FieldSort.Full.NumericType?
        public var format: String?

        public init(
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            mode: Elastic.Elasticsearch.FieldSort.Full.Mode? = nil,
            nested: Elastic.Elasticsearch.NestedSortValue? = nil,
            order: Elastic.Elasticsearch.FieldSort.Full.Order? = nil,
            unmappedType: Elastic.Elasticsearch.FieldSort.Full.UnmappedType? = nil,
            numericType: Elastic.Elasticsearch.FieldSort.Full.NumericType? = nil,
            format: String? = nil
        ) {
            self.missing = missing
            self.mode = mode
            self.nested = nested
            self.order = order
            self.unmappedType = unmappedType
            self.numericType = numericType
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.FieldSort {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
