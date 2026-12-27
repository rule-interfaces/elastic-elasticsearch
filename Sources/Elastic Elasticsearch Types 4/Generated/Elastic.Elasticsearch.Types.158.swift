public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum TasksTaskInfos: Hashable, Sendable, JSON.Coded {
        indirect case list([Elastic.Elasticsearch.TasksTaskInfo])
        indirect case object([String: Elastic.Elasticsearch.TasksParentTaskInfo])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.TasksTaskInfos {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.TasksTaskInfo.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Elastic.Elasticsearch.TasksParentTaskInfo.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.TasksTaskInfo.coder).json(value)
                case .object(let value): try JSON.Dictionary(Elastic.Elasticsearch.TasksParentTaskInfo.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
