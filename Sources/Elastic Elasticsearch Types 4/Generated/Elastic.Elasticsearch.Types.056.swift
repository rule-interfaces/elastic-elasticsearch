public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceRerankRerankInput: Hashable, Sendable, JSON.Coded {
        indirect case inferenceRerankRerankStringInput(Elastic.Elasticsearch.InferenceRerankRerankStringInput)
        indirect case inferenceRerankRerankObjectInput(Elastic.Elasticsearch.InferenceRerankRerankObjectInput)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceRerankRerankInput {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isArray { return .inferenceRerankRerankStringInput(try Elastic.Elasticsearch.InferenceRerankRerankStringInput.coder.parse(json: json)) }
                if json.isObject || json.isArray { return .inferenceRerankRerankObjectInput(try Elastic.Elasticsearch.InferenceRerankRerankObjectInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceRerankRerankStringInput(let value): try Elastic.Elasticsearch.InferenceRerankRerankStringInput.coder.json(value)
                case .inferenceRerankRerankObjectInput(let value): try Elastic.Elasticsearch.InferenceRerankRerankObjectInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
