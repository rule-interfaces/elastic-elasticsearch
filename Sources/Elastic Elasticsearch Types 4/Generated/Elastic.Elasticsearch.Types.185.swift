public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceDecisionDecisionQuestion: Hashable, Sendable, JSON.Coded {
        indirect case inferenceDecisionPredicateDecisionQuestion(Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion)
        indirect case inferenceDecisionChoiceDecisionQuestion(Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion)
        indirect case inferenceDecisionScoreDecisionQuestion(Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceDecisionDecisionQuestion {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") {
                    return .inferenceDecisionChoiceDecisionQuestion(try Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("score") {
                    return .inferenceDecisionScoreDecisionQuestion(try Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("predicate") {
                    return .inferenceDecisionPredicateDecisionQuestion(try Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferenceDecisionPredicateDecisionQuestion(let value): try Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion.coder.json(value)
                case .inferenceDecisionChoiceDecisionQuestion(let value): try Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.coder.json(value)
                case .inferenceDecisionScoreDecisionQuestion(let value): try Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
