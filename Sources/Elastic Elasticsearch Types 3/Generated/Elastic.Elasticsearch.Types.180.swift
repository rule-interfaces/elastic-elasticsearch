public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlEsqlApproximation: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case esqlEsqlApproximationSettings(Elastic.Elasticsearch.EsqlEsqlApproximationSettings)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlEsqlApproximation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .esqlEsqlApproximationSettings(try Elastic.Elasticsearch.EsqlEsqlApproximationSettings.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .esqlEsqlApproximationSettings(let value): try Elastic.Elasticsearch.EsqlEsqlApproximationSettings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
