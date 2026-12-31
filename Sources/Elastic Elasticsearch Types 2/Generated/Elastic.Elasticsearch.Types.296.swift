public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeEvaluationSummaryAucRocCurveItem: Hashable, Sendable, JSON.Coded {
        public var tpr: Double
        public var fpr: Double
        public var threshold: Double

        public init(tpr: Double, fpr: Double, threshold: Double) {
            self.tpr = tpr
            self.fpr = fpr
            self.threshold = threshold
        }
    }
}
