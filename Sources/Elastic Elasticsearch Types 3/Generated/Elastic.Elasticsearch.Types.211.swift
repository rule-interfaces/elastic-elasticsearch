public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlZeroShotClassificationInferenceUpdateOptions: Hashable, Sendable, JSON.Coded {
        public var labels: [String]
        public var tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions?
        public var resultsField: String?
        public var multiLabel: Bool?

        public init(labels: [String], tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions? = nil, resultsField: String? = nil, multiLabel: Bool? = nil) {
            self.labels = labels
            self.tokenization = tokenization
            self.resultsField = resultsField
            self.multiLabel = multiLabel
        }
    }
}
