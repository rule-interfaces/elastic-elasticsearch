public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum QueryDslTermsQueryField: Hashable, Sendable, JSON.Coded {
        indirect case list([Elastic.Elasticsearch.FieldValue])
        indirect case queryDslTermsLookup(Elastic.Elasticsearch.QueryDslTermsLookup)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslTermsQueryField {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["index", "id", "path"]) { return .queryDslTermsLookup(try Elastic.Elasticsearch.QueryDslTermsLookup.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.FieldValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.FieldValue.coder).json(value)
                case .queryDslTermsLookup(let value): try Elastic.Elasticsearch.QueryDslTermsLookup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
