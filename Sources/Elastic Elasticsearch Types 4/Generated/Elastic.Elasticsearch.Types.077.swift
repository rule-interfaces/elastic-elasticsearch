public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeClassificationSummary: Hashable, Sendable, JSON.Coded {
        public var aucRoc: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationSummaryAucRoc?
        public var accuracy: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryAccuracy?
        public var multiclassConfusionMatrix: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryMulticlassConfusionMatrix?
        public var precision: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryPrecision?
        public var recall: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryRecall?

        public init(
            aucRoc: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationSummaryAucRoc? = nil,
            accuracy: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryAccuracy? = nil,
            multiclassConfusionMatrix: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryMulticlassConfusionMatrix? = nil,
            precision: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryPrecision? = nil,
            recall: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummaryRecall? = nil
        ) {
            self.aucRoc = aucRoc
            self.accuracy = accuracy
            self.multiclassConfusionMatrix = multiclassConfusionMatrix
            self.precision = precision
            self.recall = recall
        }
    }
}
