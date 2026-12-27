public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceEmbeddingContentInput: Hashable, Sendable, JSON.Coded {
        indirect case inferenceEmbeddingContentObject(Elastic.Elasticsearch.InferenceEmbeddingContentObject)
        indirect case list([Elastic.Elasticsearch.InferenceEmbeddingContentObject])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingContentInput {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["content"]) {
                    return .inferenceEmbeddingContentObject(try Elastic.Elasticsearch.InferenceEmbeddingContentObject.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.InferenceEmbeddingContentObject.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceEmbeddingContentObject(let value): try Elastic.Elasticsearch.InferenceEmbeddingContentObject.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.InferenceEmbeddingContentObject.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
