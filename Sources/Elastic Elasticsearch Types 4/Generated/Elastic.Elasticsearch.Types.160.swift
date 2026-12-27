public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlNamedParameterValue: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.EsqlSingleOrMultiValue)
        indirect case esqlClassifiedNamedParameter(Elastic.Elasticsearch.EsqlClassifiedNamedParameter)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlNamedParameterValue {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString || json.isBool || json.isArray { return .any(try Elastic.Elasticsearch.EsqlSingleOrMultiValue.coder.parse(json: json)) }
                if json.isObject { return .esqlClassifiedNamedParameter(try Elastic.Elasticsearch.EsqlClassifiedNamedParameter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.EsqlSingleOrMultiValue.coder.json(value)
                case .esqlClassifiedNamedParameter(let value): try Elastic.Elasticsearch.EsqlClassifiedNamedParameter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
