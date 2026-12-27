public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum IlmExplainLifecycleLifecycleExplain: Hashable, Sendable, JSON.Coded {
        indirect case ilmExplainLifecycleLifecycleExplainManaged(Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged)
        indirect case ilmExplainLifecycleLifecycleExplainUnmanaged(Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplain {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["managed"] == .string("true") {
                    return .ilmExplainLifecycleLifecycleExplainManaged(try Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged.coder.parse(json: json))
                }
                if json.isObject && json["managed"] == .string("false") {
                    return .ilmExplainLifecycleLifecycleExplainUnmanaged(try Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ilmExplainLifecycleLifecycleExplainManaged(let value): try Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged.coder.json(value)
                case .ilmExplainLifecycleLifecycleExplainUnmanaged(let value): try Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
