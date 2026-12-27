public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeEvaluationSummaryAucRoc: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var curve: [Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationSummaryAucRocCurveItem]?

        public init(value: Double, curve: [Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationSummaryAucRocCurveItem]? = nil) {
            self.value = value
            self.curve = curve
        }
    }
}
