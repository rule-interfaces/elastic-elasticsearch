public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlQuestionAnsweringInferenceUpdateOptions: Hashable, Sendable, JSON.Coded {
        public var question: String
        public var numTopClasses: Int64?
        public var tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions?
        public var resultsField: String?
        public var maxAnswerLength: Int64?

        public init(
            question: String,
            numTopClasses: Int64? = nil,
            tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions? = nil,
            resultsField: String? = nil,
            maxAnswerLength: Int64? = nil
        ) {
            self.question = question
            self.numTopClasses = numTopClasses
            self.tokenization = tokenization
            self.resultsField = resultsField
            self.maxAnswerLength = maxAnswerLength
        }
    }
}
