public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceStringGroup: Hashable, Sendable, JSON.Coded {
        indirect case inferenceString(Elastic.Elasticsearch.InferenceString)
        indirect case list([Elastic.Elasticsearch.InferenceString])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceStringGroup {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["type", "value"]) { return .inferenceString(try Elastic.Elasticsearch.InferenceString.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.InferenceString.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceString(let value): try Elastic.Elasticsearch.InferenceString.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.InferenceString.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
