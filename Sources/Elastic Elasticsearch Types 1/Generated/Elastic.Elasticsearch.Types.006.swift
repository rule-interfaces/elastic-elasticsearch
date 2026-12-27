public import JSON

extension Elastic.Elasticsearch {
    public enum Duration: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case minusOne(String)
        indirect case _0(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.Duration {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("-1")].contains(json) { return .minusOne(try String.coder.parse(json: json)) }
                if json.isString && [.string("0")].contains(json) { return ._0(try String.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .minusOne(let value): try String.coder.json(value)
                case ._0(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
