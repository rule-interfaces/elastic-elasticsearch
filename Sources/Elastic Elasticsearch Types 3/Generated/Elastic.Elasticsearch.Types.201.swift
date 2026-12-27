public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceRerankRerankObjectInput: Hashable, Sendable, JSON.Coded {
        indirect case inferenceRerankRerankInputObject(Elastic.Elasticsearch.InferenceRerankRerankInputObject)
        indirect case list([Elastic.Elasticsearch.InferenceRerankRerankInputObject])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceRerankRerankObjectInput {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["type", "value"]) {
                    return .inferenceRerankRerankInputObject(try Elastic.Elasticsearch.InferenceRerankRerankInputObject.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.InferenceRerankRerankInputObject.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceRerankRerankInputObject(let value): try Elastic.Elasticsearch.InferenceRerankRerankInputObject.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.InferenceRerankRerankInputObject.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
