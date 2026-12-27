public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeClassificationSummaryAccuracy: Hashable, Sendable, JSON.Coded {
        public var classes: [Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationClass]
        public var overallAccuracy: Double

        public init(classes: [Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationClass], overallAccuracy: Double) {
            self.classes = classes
            self.overallAccuracy = overallAccuracy
        }
    }
}
