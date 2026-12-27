public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceDocumentExtractionDocumentExtractionInput: Hashable, Sendable, JSON.Coded {
        indirect case inferenceDocumentExtractionDocumentExtractionContentObject(Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObject)
        indirect case list([Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObject])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionInput {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["content"]) {
                    return .inferenceDocumentExtractionDocumentExtractionContentObject(try Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObject.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObject.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceDocumentExtractionDocumentExtractionContentObject(let value): try Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObject.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObject.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
