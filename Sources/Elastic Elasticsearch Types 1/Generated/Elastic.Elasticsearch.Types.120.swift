public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsStringStatsAggregate: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var minLength: Elastic.Elasticsearch.AggregationsStringStatsAggregate.MinLength
        public var maxLength: Elastic.Elasticsearch.AggregationsStringStatsAggregate.MaxLength
        public var avgLength: Elastic.Elasticsearch.AggregationsStringStatsAggregate.AvgLength
        public var entropy: Elastic.Elasticsearch.AggregationsStringStatsAggregate.Entropy
        public var meta: [String: JSON]?
        public var distribution: Elastic.Elasticsearch.AggregationsStringStatsAggregate.Distribution?
        public var minLengthAsString: String?
        public var maxLengthAsString: String?
        public var avgLengthAsString: String?

        public init(
            count: Int64,
            minLength: Elastic.Elasticsearch.AggregationsStringStatsAggregate.MinLength,
            maxLength: Elastic.Elasticsearch.AggregationsStringStatsAggregate.MaxLength,
            avgLength: Elastic.Elasticsearch.AggregationsStringStatsAggregate.AvgLength,
            entropy: Elastic.Elasticsearch.AggregationsStringStatsAggregate.Entropy,
            meta: [String: JSON]? = nil,
            distribution: Elastic.Elasticsearch.AggregationsStringStatsAggregate.Distribution? = nil,
            minLengthAsString: String? = nil,
            maxLengthAsString: String? = nil,
            avgLengthAsString: String? = nil
        ) {
            self.count = count
            self.minLength = minLength
            self.maxLength = maxLength
            self.avgLength = avgLength
            self.entropy = entropy
            self.meta = meta
            self.distribution = distribution
            self.minLengthAsString = minLengthAsString
            self.maxLengthAsString = maxLengthAsString
            self.avgLengthAsString = avgLengthAsString
        }
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate.MinLength {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate.MaxLength {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate.AvgLength {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate.Entropy {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate.Distribution {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate {
    public enum MinLength: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate {
    public enum MaxLength: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate {
    public enum AvgLength: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate {
    public enum Entropy: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStringStatsAggregate {
    public enum Distribution: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Double])
        indirect case text(String)
        case other(JSON)
    }
}
