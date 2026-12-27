public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeOutlierDetectionSummary: Hashable, Sendable, JSON.Coded {
        public var aucRoc: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationSummaryAucRoc?
        public var precision: [String: Double]?
        public var recall: [String: Double]?
        public var confusionMatrix: [String: Elastic.Elasticsearch.MlEvaluateDataFrameConfusionMatrixThreshold]?

        public init(
            aucRoc: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationSummaryAucRoc? = nil,
            precision: [String: Double]? = nil,
            recall: [String: Double]? = nil,
            confusionMatrix: [String: Elastic.Elasticsearch.MlEvaluateDataFrameConfusionMatrixThreshold]? = nil
        ) {
            self.aucRoc = aucRoc
            self.precision = precision
            self.recall = recall
            self.confusionMatrix = confusionMatrix
        }
    }
}
