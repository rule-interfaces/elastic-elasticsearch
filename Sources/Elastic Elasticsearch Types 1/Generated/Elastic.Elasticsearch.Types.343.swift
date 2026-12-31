public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDecisionChoiceDecisionQuestion: Hashable, Sendable, JSON.Coded {
        public var instructions: String
        public let type: Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.TypeValue
        public var choices: [String: Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.Choices]

        public init(instructions: String, choices: [String: Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.Choices]) {
            self.instructions = instructions
            self.choices = choices
            self.type = .choice
        }

        private init(
            instructions: String,
            type: Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.TypeValue,
            choices: [String: Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.Choices]
        ) {
            self.instructions = instructions
            self.type = type
            self.choices = choices
        }
    }
}

extension Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion.Choices {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}

extension Elastic.Elasticsearch.InferenceDecisionChoiceDecisionQuestion {
    public enum Choices: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
