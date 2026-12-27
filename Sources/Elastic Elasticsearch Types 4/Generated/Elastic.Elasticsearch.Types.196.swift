public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlZeroShotClassificationInferenceOptions: Hashable, Sendable, JSON.Coded {
        public var classificationLabels: [String]
        public var tokenization: Elastic.Elasticsearch.MlTokenizationConfigContainer?
        public var hypothesisTemplate: String?
        public var resultsField: String?
        public var multiLabel: Bool?
        public var labels: [String]?

        public init(
            classificationLabels: [String],
            tokenization: Elastic.Elasticsearch.MlTokenizationConfigContainer? = nil,
            hypothesisTemplate: String? = nil,
            resultsField: String? = nil,
            multiLabel: Bool? = nil,
            labels: [String]? = nil
        ) {
            self.classificationLabels = classificationLabels
            self.tokenization = tokenization
            self.hypothesisTemplate = hypothesisTemplate
            self.resultsField = resultsField
            self.multiLabel = multiLabel
            self.labels = labels
        }
    }
}
