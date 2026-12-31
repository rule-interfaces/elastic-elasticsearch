public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityRoleTemplateInlineQuery: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityRoleTemplateInlineQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .queryDslQueryContainer(try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .queryDslQueryContainer(let value): try Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
