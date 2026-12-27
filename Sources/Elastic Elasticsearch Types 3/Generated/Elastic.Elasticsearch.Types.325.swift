public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisFeatureProcessor: Hashable, Sendable, JSON.Coded {
        public var frequencyEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorFrequencyEncoding?
        public var multiEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorMultiEncoding?
        public var nGramEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorNGramEncoding?
        public var oneHotEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorOneHotEncoding?
        public var targetMeanEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorTargetMeanEncoding?

        public init(
            frequencyEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorFrequencyEncoding? = nil,
            multiEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorMultiEncoding? = nil,
            nGramEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorNGramEncoding? = nil,
            oneHotEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorOneHotEncoding? = nil,
            targetMeanEncoding: Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessorTargetMeanEncoding? = nil
        ) {
            self.frequencyEncoding = frequencyEncoding
            self.multiEncoding = multiEncoding
            self.nGramEncoding = nGramEncoding
            self.oneHotEncoding = oneHotEncoding
            self.targetMeanEncoding = targetMeanEncoding
        }
    }
}
