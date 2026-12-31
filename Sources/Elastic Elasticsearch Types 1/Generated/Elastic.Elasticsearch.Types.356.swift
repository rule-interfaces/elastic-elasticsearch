public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsArrayPercentilesItem: Hashable, Sendable, JSON.Coded {
        public var key: Double
        public var value: Elastic.Elasticsearch.AggregationsArrayPercentilesItem.Value
        public var valueAsString: String?

        public init(key: Double, value: Elastic.Elasticsearch.AggregationsArrayPercentilesItem.Value, valueAsString: String? = nil) {
            self.key = key
            self.value = value
            self.valueAsString = valueAsString
        }
    }
}

extension Elastic.Elasticsearch.AggregationsArrayPercentilesItem.Value {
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

extension Elastic.Elasticsearch.AggregationsArrayPercentilesItem {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
