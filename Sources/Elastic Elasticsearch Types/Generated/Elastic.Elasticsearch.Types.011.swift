public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum MsearchResponseItem: Hashable, Sendable, JSON.Coded {
        indirect case msearchMultiSearchItem(Elastic.Elasticsearch.MsearchMultiSearchItem)
        indirect case errorResponseBase(Elastic.Elasticsearch.ErrorResponseBase)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MsearchResponseItem {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["took", "timed_out", "_shards", "hits", "status"]) {
                    return .msearchMultiSearchItem(try Elastic.Elasticsearch.MsearchMultiSearchItem.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["error", "status"]) { return .errorResponseBase(try Elastic.Elasticsearch.ErrorResponseBase.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .msearchMultiSearchItem(let value): try Elastic.Elasticsearch.MsearchMultiSearchItem.coder.json(value)
                case .errorResponseBase(let value): try Elastic.Elasticsearch.ErrorResponseBase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
