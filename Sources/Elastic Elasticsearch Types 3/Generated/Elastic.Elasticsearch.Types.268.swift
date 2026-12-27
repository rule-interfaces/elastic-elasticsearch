public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum QueryDslLike: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case queryDslLikeDocument(Elastic.Elasticsearch.QueryDslLikeDocument)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslLike {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .queryDslLikeDocument(try Elastic.Elasticsearch.QueryDslLikeDocument.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .queryDslLikeDocument(let value): try Elastic.Elasticsearch.QueryDslLikeDocument.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
