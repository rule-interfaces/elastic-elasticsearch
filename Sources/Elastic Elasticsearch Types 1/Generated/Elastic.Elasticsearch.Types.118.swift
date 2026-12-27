public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsStatsBucketAggregate: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var min: Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Min
        public var max: Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Max
        public var avg: Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Avg
        public var sum: Double
        public var meta: [String: JSON]?
        public var minAsString: String?
        public var maxAsString: String?
        public var avgAsString: String?
        public var sumAsString: String?

        public init(
            count: Int64,
            min: Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Min,
            max: Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Max,
            avg: Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Avg,
            sum: Double,
            meta: [String: JSON]? = nil,
            minAsString: String? = nil,
            maxAsString: String? = nil,
            avgAsString: String? = nil,
            sumAsString: String? = nil
        ) {
            self.count = count
            self.min = min
            self.max = max
            self.avg = avg
            self.sum = sum
            self.meta = meta
            self.minAsString = minAsString
            self.maxAsString = maxAsString
            self.avgAsString = avgAsString
            self.sumAsString = sumAsString
        }
    }
}

extension Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Min {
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

extension Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Max {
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

extension Elastic.Elasticsearch.AggregationsStatsBucketAggregate.Avg {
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

extension Elastic.Elasticsearch.AggregationsStatsBucketAggregate {
    public enum Min: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStatsBucketAggregate {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStatsBucketAggregate {
    public enum Avg: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
