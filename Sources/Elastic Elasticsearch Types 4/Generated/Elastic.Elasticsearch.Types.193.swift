public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelConfigMetadata: Hashable, Sendable, JSON.Coded {
        public var modelAliases: [String]?
        public var featureImportanceBaseline: [String: String]?
        public var hyperparameters: [Elastic.Elasticsearch.MlHyperparameter]?
        public var totalFeatureImportance: [Elastic.Elasticsearch.MlTotalFeatureImportance]?

        public init(
            modelAliases: [String]? = nil,
            featureImportanceBaseline: [String: String]? = nil,
            hyperparameters: [Elastic.Elasticsearch.MlHyperparameter]? = nil,
            totalFeatureImportance: [Elastic.Elasticsearch.MlTotalFeatureImportance]? = nil
        ) {
            self.modelAliases = modelAliases
            self.featureImportanceBaseline = featureImportanceBaseline
            self.hyperparameters = hyperparameters
            self.totalFeatureImportance = totalFeatureImportance
        }
    }
}
