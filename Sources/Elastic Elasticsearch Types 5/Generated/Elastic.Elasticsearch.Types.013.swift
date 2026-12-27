public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch {
    public enum ReindexRethrottleReindexTasks: Hashable, Sendable, JSON.Coded {
        indirect case list([Elastic.Elasticsearch.ReindexRethrottleReindexTask])
        indirect case object([String: Elastic.Elasticsearch.ReindexRethrottleParentReindexTask])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ReindexRethrottleReindexTasks {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.ReindexRethrottleReindexTask.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Elastic.Elasticsearch.ReindexRethrottleParentReindexTask.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.ReindexRethrottleReindexTask.coder).json(value)
                case .object(let value): try JSON.Dictionary(Elastic.Elasticsearch.ReindexRethrottleParentReindexTask.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
