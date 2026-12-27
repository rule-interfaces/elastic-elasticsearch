public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum MgetResponseItem: Hashable, Sendable, JSON.Coded {
        indirect case getGetResult(Elastic.Elasticsearch.GetGetResult)
        indirect case mgetMultiGetError(Elastic.Elasticsearch.MgetMultiGetError)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MgetResponseItem {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["_index", "found", "_id"]) { return .getGetResult(try Elastic.Elasticsearch.GetGetResult.coder.parse(json: json)) }
                if json.isObject && Elastic.Elasticsearch.has(json, ["error", "_id", "_index"]) { return .mgetMultiGetError(try Elastic.Elasticsearch.MgetMultiGetError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getGetResult(let value): try Elastic.Elasticsearch.GetGetResult.coder.json(value)
                case .mgetMultiGetError(let value): try Elastic.Elasticsearch.MgetMultiGetError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
