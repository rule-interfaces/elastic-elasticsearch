public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceRerankRerankQuery: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inferenceRerankRerankInputObject(Elastic.Elasticsearch.InferenceRerankRerankInputObject)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceRerankRerankQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["type", "value"]) {
                    return .inferenceRerankRerankInputObject(try Elastic.Elasticsearch.InferenceRerankRerankInputObject.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inferenceRerankRerankInputObject(let value): try Elastic.Elasticsearch.InferenceRerankRerankInputObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
