public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceContentObject: Hashable, Sendable, JSON.Coded {
        indirect case inferenceTextContent(Elastic.Elasticsearch.InferenceTextContent)
        indirect case inferenceImageUrlContent(Elastic.Elasticsearch.InferenceImageUrlContent)
        indirect case inferenceFileContentPart(Elastic.Elasticsearch.InferenceFileContentPart)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceContentObject {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .inferenceTextContent(try Elastic.Elasticsearch.InferenceTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .inferenceImageUrlContent(try Elastic.Elasticsearch.InferenceImageUrlContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .inferenceFileContentPart(try Elastic.Elasticsearch.InferenceFileContentPart.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceTextContent(let value): try Elastic.Elasticsearch.InferenceTextContent.coder.json(value)
                case .inferenceImageUrlContent(let value): try Elastic.Elasticsearch.InferenceImageUrlContent.coder.json(value)
                case .inferenceFileContentPart(let value): try Elastic.Elasticsearch.InferenceFileContentPart.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
