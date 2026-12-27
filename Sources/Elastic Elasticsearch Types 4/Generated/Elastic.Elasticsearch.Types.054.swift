public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceEmbeddingInput: Hashable, Sendable, JSON.Coded {
        indirect case inferenceEmbeddingStringInput(Elastic.Elasticsearch.InferenceEmbeddingStringInput)
        indirect case inferenceEmbeddingContentInput(Elastic.Elasticsearch.InferenceEmbeddingContentInput)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingInput {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isArray { return .inferenceEmbeddingStringInput(try Elastic.Elasticsearch.InferenceEmbeddingStringInput.coder.parse(json: json)) }
                if json.isObject || json.isArray { return .inferenceEmbeddingContentInput(try Elastic.Elasticsearch.InferenceEmbeddingContentInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceEmbeddingStringInput(let value): try Elastic.Elasticsearch.InferenceEmbeddingStringInput.coder.json(value)
                case .inferenceEmbeddingContentInput(let value): try Elastic.Elasticsearch.InferenceEmbeddingContentInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
