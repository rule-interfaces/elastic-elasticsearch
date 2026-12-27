public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum Sort: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.SortCombinations)
        indirect case list([Elastic.Elasticsearch.SortCombinations])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.Sort {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .any(try Elastic.Elasticsearch.SortCombinations.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SortCombinations.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.SortCombinations.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SortCombinations.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
