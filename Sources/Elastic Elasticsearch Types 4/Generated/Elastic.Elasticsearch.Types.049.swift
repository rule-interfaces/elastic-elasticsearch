public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceCompletionToolType: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inferenceCompletionToolChoice(Elastic.Elasticsearch.InferenceCompletionToolChoice)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceCompletionToolType {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["type", "function"]) {
                    return .inferenceCompletionToolChoice(try Elastic.Elasticsearch.InferenceCompletionToolChoice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inferenceCompletionToolChoice(let value): try Elastic.Elasticsearch.InferenceCompletionToolChoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
