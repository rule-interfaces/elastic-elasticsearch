public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum EsqlESQLParams: Hashable, Sendable, JSON.Coded {
        indirect case esqlSingleOrMultiValueList([Elastic.Elasticsearch.EsqlSingleOrMultiValue])
        indirect case esqlTypesNamedValueList([[String: Elastic.Elasticsearch.EsqlNamedParameterValue]])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.EsqlESQLParams {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .esqlSingleOrMultiValueList(try JSON.Array(Elastic.Elasticsearch.EsqlSingleOrMultiValue.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .esqlTypesNamedValueList(try JSON.Array(JSON.Dictionary(Elastic.Elasticsearch.EsqlNamedParameterValue.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .esqlSingleOrMultiValueList(let value): try JSON.Array(Elastic.Elasticsearch.EsqlSingleOrMultiValue.coder).json(value)
                case .esqlTypesNamedValueList(let value): try JSON.Array(JSON.Dictionary(Elastic.Elasticsearch.EsqlNamedParameterValue.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
