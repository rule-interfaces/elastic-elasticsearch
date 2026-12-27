public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelDefinition: Hashable, Sendable, JSON.Coded {
        public var trainedModel: Elastic.Elasticsearch.MlPutTrainedModelTrainedModel
        public var preprocessors: [Elastic.Elasticsearch.MlPutTrainedModelPreprocessor]?

        public init(trainedModel: Elastic.Elasticsearch.MlPutTrainedModelTrainedModel, preprocessors: [Elastic.Elasticsearch.MlPutTrainedModelPreprocessor]? = nil) {
            self.trainedModel = trainedModel
            self.preprocessors = preprocessors
        }
    }
}
