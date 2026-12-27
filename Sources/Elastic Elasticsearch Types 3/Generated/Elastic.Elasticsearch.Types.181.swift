public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlEsqlExemplars: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case esqlEsqlExemplarsSettings(Elastic.Elasticsearch.EsqlEsqlExemplarsSettings)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlEsqlExemplars {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .esqlEsqlExemplarsSettings(try Elastic.Elasticsearch.EsqlEsqlExemplarsSettings.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .esqlEsqlExemplarsSettings(let value): try Elastic.Elasticsearch.EsqlEsqlExemplarsSettings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
