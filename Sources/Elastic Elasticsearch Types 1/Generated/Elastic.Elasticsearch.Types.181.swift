public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsAggregationRange: Hashable, Sendable, JSON.Coded {
        public var from: Elastic.Elasticsearch.AggregationsAggregationRange.From?
        public var key: String?
        public var to: Elastic.Elasticsearch.AggregationsAggregationRange.To?

        public init(from: Elastic.Elasticsearch.AggregationsAggregationRange.From? = nil, key: String? = nil, to: Elastic.Elasticsearch.AggregationsAggregationRange.To? = nil) {
            self.from = from
            self.key = key
            self.to = to
        }
    }
}

extension Elastic.Elasticsearch.AggregationsAggregationRange.From {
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

extension Elastic.Elasticsearch.AggregationsAggregationRange.To {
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

extension Elastic.Elasticsearch.AggregationsAggregationRange {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsAggregationRange {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
