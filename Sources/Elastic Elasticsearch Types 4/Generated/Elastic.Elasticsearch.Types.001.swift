public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum SearchSourceConfig: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case any(Elastic.Elasticsearch.SearchSourceFilter)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchSourceConfig {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject || json.isString || json.isArray { return .any(try Elastic.Elasticsearch.SearchSourceFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.SearchSourceFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
