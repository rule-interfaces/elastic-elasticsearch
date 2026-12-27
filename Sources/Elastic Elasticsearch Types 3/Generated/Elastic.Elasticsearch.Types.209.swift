public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelPreprocessor: Hashable, Sendable, JSON.Coded {
        public var frequencyEncoding: Elastic.Elasticsearch.MlPutTrainedModelFrequencyEncodingPreprocessor?
        public var oneHotEncoding: Elastic.Elasticsearch.MlPutTrainedModelOneHotEncodingPreprocessor?
        public var targetMeanEncoding: Elastic.Elasticsearch.MlPutTrainedModelTargetMeanEncodingPreprocessor?

        public init(
            frequencyEncoding: Elastic.Elasticsearch.MlPutTrainedModelFrequencyEncodingPreprocessor? = nil,
            oneHotEncoding: Elastic.Elasticsearch.MlPutTrainedModelOneHotEncodingPreprocessor? = nil,
            targetMeanEncoding: Elastic.Elasticsearch.MlPutTrainedModelTargetMeanEncodingPreprocessor? = nil
        ) {
            self.frequencyEncoding = frequencyEncoding
            self.oneHotEncoding = oneHotEncoding
            self.targetMeanEncoding = targetMeanEncoding
        }
    }
}
