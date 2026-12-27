public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum InferenceDecisionDecisionScoreLevel: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inferenceDecisionDecisionScoreLevelObject(Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevelObject)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevel {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["label"]) {
                    return .inferenceDecisionDecisionScoreLevelObject(try Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevelObject.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inferenceDecisionDecisionScoreLevelObject(let value): try Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevelObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
