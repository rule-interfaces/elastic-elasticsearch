public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeClassificationSummaryMulticlassConfusionMatrix: Hashable, Sendable, JSON.Coded {
        public var confusionMatrix: [Elastic.Elasticsearch.MlEvaluateDataFrameConfusionMatrixItem]
        public var otherActualClassCount: Int64

        public init(confusionMatrix: [Elastic.Elasticsearch.MlEvaluateDataFrameConfusionMatrixItem], otherActualClassCount: Int64) {
            self.confusionMatrix = confusionMatrix
            self.otherActualClassCount = otherActualClassCount
        }
    }
}
