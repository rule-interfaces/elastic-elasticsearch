public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceDecisionAnswer: Hashable, Sendable, JSON.Coded {
        indirect case inferencePredicateDecisionAnswer(Elastic.Elasticsearch.InferencePredicateDecisionAnswer)
        indirect case inferenceChoiceDecisionAnswer(Elastic.Elasticsearch.InferenceChoiceDecisionAnswer)
        indirect case inferenceScoreDecisionAnswer(Elastic.Elasticsearch.InferenceScoreDecisionAnswer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceDecisionAnswer {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .inferenceChoiceDecisionAnswer(try Elastic.Elasticsearch.InferenceChoiceDecisionAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .inferenceScoreDecisionAnswer(try Elastic.Elasticsearch.InferenceScoreDecisionAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("predicate") {
                    return .inferencePredicateDecisionAnswer(try Elastic.Elasticsearch.InferencePredicateDecisionAnswer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inferencePredicateDecisionAnswer(let value): try Elastic.Elasticsearch.InferencePredicateDecisionAnswer.coder.json(value)
                case .inferenceChoiceDecisionAnswer(let value): try Elastic.Elasticsearch.InferenceChoiceDecisionAnswer.coder.json(value)
                case .inferenceScoreDecisionAnswer(let value): try Elastic.Elasticsearch.InferenceScoreDecisionAnswer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
