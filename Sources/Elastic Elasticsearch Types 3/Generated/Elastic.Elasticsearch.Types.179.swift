public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlSingleOrMultiValue: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.FieldValue)
        indirect case list([Elastic.Elasticsearch.FieldValue])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlSingleOrMultiValue {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString || json.isBool { return .any(try Elastic.Elasticsearch.FieldValue.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.FieldValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.FieldValue.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.FieldValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
