public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlNerInferenceOptions: Hashable, Sendable, JSON.Coded {
        public var tokenization: Elastic.Elasticsearch.MlTokenizationConfigContainer?
        public var resultsField: String?
        public var classificationLabels: [String]?
        public var vocabulary: Elastic.Elasticsearch.MlVocabulary?

        public init(
            tokenization: Elastic.Elasticsearch.MlTokenizationConfigContainer? = nil,
            resultsField: String? = nil,
            classificationLabels: [String]? = nil,
            vocabulary: Elastic.Elasticsearch.MlVocabulary? = nil
        ) {
            self.tokenization = tokenization
            self.resultsField = resultsField
            self.classificationLabels = classificationLabels
            self.vocabulary = vocabulary
        }
    }
}
