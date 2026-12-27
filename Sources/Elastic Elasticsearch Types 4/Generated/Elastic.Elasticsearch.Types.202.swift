public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlQuestionAnsweringInferenceOptions: Hashable, Sendable, JSON.Coded {
        public var numTopClasses: Int64?
        public var tokenization: Elastic.Elasticsearch.MlTokenizationConfigContainer?
        public var resultsField: String?
        public var maxAnswerLength: Int64?

        public init(numTopClasses: Int64? = nil, tokenization: Elastic.Elasticsearch.MlTokenizationConfigContainer? = nil, resultsField: String? = nil, maxAnswerLength: Int64? = nil) {
            self.numTopClasses = numTopClasses
            self.tokenization = tokenization
            self.resultsField = resultsField
            self.maxAnswerLength = maxAnswerLength
        }
    }
}
