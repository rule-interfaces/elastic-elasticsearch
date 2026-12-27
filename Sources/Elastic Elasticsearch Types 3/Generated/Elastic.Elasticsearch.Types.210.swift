public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTextClassificationInferenceUpdateOptions: Hashable, Sendable, JSON.Coded {
        public var numTopClasses: Int64?
        public var tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions?
        public var resultsField: String?
        public var classificationLabels: [String]?

        public init(numTopClasses: Int64? = nil, tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions? = nil, resultsField: String? = nil, classificationLabels: [String]? = nil) {
            self.numTopClasses = numTopClasses
            self.tokenization = tokenization
            self.resultsField = resultsField
            self.classificationLabels = classificationLabels
        }
    }
}
