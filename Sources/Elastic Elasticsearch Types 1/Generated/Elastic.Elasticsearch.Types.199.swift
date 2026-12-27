public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsBucketsVoid: Hashable, Sendable, JSON.Coded {
        indirect case object([String: JSON])
        indirect case list([JSON])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsBucketsVoid {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(JSON.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(JSON.coder).json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
