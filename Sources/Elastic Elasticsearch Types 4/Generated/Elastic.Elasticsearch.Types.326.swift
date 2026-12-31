public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelEnsemble: Hashable, Sendable, JSON.Coded {
        public var trainedModels: [Elastic.Elasticsearch.MlPutTrainedModelTrainedModel]
        public var aggregateOutput: Elastic.Elasticsearch.MlPutTrainedModelAggregateOutput?
        public var classificationLabels: [String]?
        public var featureNames: [String]?
        public var targetType: String?

        public init(
            trainedModels: [Elastic.Elasticsearch.MlPutTrainedModelTrainedModel],
            aggregateOutput: Elastic.Elasticsearch.MlPutTrainedModelAggregateOutput? = nil,
            classificationLabels: [String]? = nil,
            featureNames: [String]? = nil,
            targetType: String? = nil
        ) {
            self.trainedModels = trainedModels
            self.aggregateOutput = aggregateOutput
            self.classificationLabels = classificationLabels
            self.featureNames = featureNames
            self.targetType = targetType
        }
    }
}
