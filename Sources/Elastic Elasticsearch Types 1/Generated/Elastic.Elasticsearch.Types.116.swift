public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBucketMetricValueAggregate: Hashable, Sendable, JSON.Coded {
        public var value: Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate.Value
        public var keys: [String]
        public var meta: [String: JSON]?
        public var valueAsString: String?

        public init(value: Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate.Value, keys: [String], meta: [String: JSON]? = nil, valueAsString: String? = nil) {
            self.value = value
            self.keys = keys
            self.meta = meta
            self.valueAsString = valueAsString
        }
    }
}

extension Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate.Value {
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

extension Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
