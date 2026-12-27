public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceReasoningDetail: Hashable, Sendable, JSON.Coded {
        indirect case inferenceEncryptedReasoningDetail(Elastic.Elasticsearch.InferenceEncryptedReasoningDetail)
        indirect case inferenceSummaryReasoningDetail(Elastic.Elasticsearch.InferenceSummaryReasoningDetail)
        indirect case inferenceTextReasoningDetail(Elastic.Elasticsearch.InferenceTextReasoningDetail)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceReasoningDetail {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("reasoning.encrypted") {
                    return .inferenceEncryptedReasoningDetail(try Elastic.Elasticsearch.InferenceEncryptedReasoningDetail.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning.summary") {
                    return .inferenceSummaryReasoningDetail(try Elastic.Elasticsearch.InferenceSummaryReasoningDetail.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning.text") { return .inferenceTextReasoningDetail(try Elastic.Elasticsearch.InferenceTextReasoningDetail.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceEncryptedReasoningDetail(let value): try Elastic.Elasticsearch.InferenceEncryptedReasoningDetail.coder.json(value)
                case .inferenceSummaryReasoningDetail(let value): try Elastic.Elasticsearch.InferenceSummaryReasoningDetail.coder.json(value)
                case .inferenceTextReasoningDetail(let value): try Elastic.Elasticsearch.InferenceTextReasoningDetail.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
