public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum BulkByPaginatedSearchFailure: Hashable, Sendable, JSON.Coded {
        indirect case bulkIndexByScrollFailure(Elastic.Elasticsearch.BulkIndexByScrollFailure)
        indirect case paginatedSearchFailure(Elastic.Elasticsearch.PaginatedSearchFailure)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.BulkByPaginatedSearchFailure {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["cause", "id", "index", "status"]) {
                    return .bulkIndexByScrollFailure(try Elastic.Elasticsearch.BulkIndexByScrollFailure.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["reason", "status"]) { return .paginatedSearchFailure(try Elastic.Elasticsearch.PaginatedSearchFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bulkIndexByScrollFailure(let value): try Elastic.Elasticsearch.BulkIndexByScrollFailure.coder.json(value)
                case .paginatedSearchFailure(let value): try Elastic.Elasticsearch.PaginatedSearchFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
