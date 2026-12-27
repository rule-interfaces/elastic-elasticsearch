public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeRegressionSummary: Hashable, Sendable, JSON.Coded {
        public var huber: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue?
        public var mse: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue?
        public var msle: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue?
        public var rSquared: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue?

        public init(
            huber: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue? = nil,
            mse: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue? = nil,
            msle: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue? = nil,
            rSquared: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeEvaluationValue? = nil
        ) {
            self.huber = huber
            self.mse = mse
            self.msle = msle
            self.rSquared = rSquared
        }
    }
}
