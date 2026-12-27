public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum ScriptSource: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case searchSearchRequestBody(Elastic.Elasticsearch.SearchSearchRequestBody)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ScriptSource {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .searchSearchRequestBody(try Elastic.Elasticsearch.SearchSearchRequestBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .searchSearchRequestBody(let value): try Elastic.Elasticsearch.SearchSearchRequestBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
