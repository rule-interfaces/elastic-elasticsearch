public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceEmbeddingContentObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case inferenceEmbeddingContentObjectItem(Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem)
        indirect case list([Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingContentObjectGroup {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["type", "value"]) {
                    return .inferenceEmbeddingContentObjectItem(try Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceEmbeddingContentObjectItem(let value): try Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
