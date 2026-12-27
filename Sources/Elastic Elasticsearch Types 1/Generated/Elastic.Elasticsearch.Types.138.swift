public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlTableValuesLongDouble: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case list([Double])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlTableValuesLongDouble {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
