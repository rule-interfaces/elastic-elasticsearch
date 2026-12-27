public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelInferenceFeatureImportance: Hashable, Sendable, JSON.Coded {
        public var featureName: String
        public var importance: Double?
        public var classes: [Elastic.Elasticsearch.MlTrainedModelInferenceClassImportance]?

        public init(featureName: String, importance: Double? = nil, classes: [Elastic.Elasticsearch.MlTrainedModelInferenceClassImportance]? = nil) {
            self.featureName = featureName
            self.importance = importance
            self.classes = classes
        }
    }
}
