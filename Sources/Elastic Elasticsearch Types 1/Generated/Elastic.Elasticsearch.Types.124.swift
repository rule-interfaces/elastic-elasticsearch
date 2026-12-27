public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRoaringBitmapAggregate: Hashable, Sendable, JSON.Coded {
        public var value: Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate.Value
        public var meta: [String: JSON]?

        public init(value: Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate.Value, meta: [String: JSON]? = nil) {
            self.value = value
            self.meta = meta
        }
    }
}

extension Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate.Value {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
