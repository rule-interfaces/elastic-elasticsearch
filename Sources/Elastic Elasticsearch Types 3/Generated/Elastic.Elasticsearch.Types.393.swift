public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelAggregateOutput: Hashable, Sendable, JSON.Coded {
        public var logisticRegression: Elastic.Elasticsearch.MlPutTrainedModelWeights?
        public var weightedSum: Elastic.Elasticsearch.MlPutTrainedModelWeights?
        public var weightedMode: Elastic.Elasticsearch.MlPutTrainedModelWeights?
        public var exponent: Elastic.Elasticsearch.MlPutTrainedModelWeights?

        public init(
            logisticRegression: Elastic.Elasticsearch.MlPutTrainedModelWeights? = nil,
            weightedSum: Elastic.Elasticsearch.MlPutTrainedModelWeights? = nil,
            weightedMode: Elastic.Elasticsearch.MlPutTrainedModelWeights? = nil,
            exponent: Elastic.Elasticsearch.MlPutTrainedModelWeights? = nil
        ) {
            self.logisticRegression = logisticRegression
            self.weightedSum = weightedSum
            self.weightedMode = weightedMode
            self.exponent = exponent
        }
    }
}
