public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum SearchContext: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case any(Elastic.Elasticsearch.GeoLocation)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchContext {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject || json.isArray || json.isString { return .any(try Elastic.Elasticsearch.GeoLocation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.GeoLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
