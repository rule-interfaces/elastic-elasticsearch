public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlTableValuesIntegerValue: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case list([Int64])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlTableValuesIntegerValue {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .list(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
