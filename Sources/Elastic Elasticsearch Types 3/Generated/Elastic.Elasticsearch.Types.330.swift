public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationRegressionMetrics: Hashable, Sendable, JSON.Coded {
        public var mse: [String: JSON]?
        public var msle: Elastic.Elasticsearch.MlDataframeEvaluationRegressionMetricsMsle?
        public var huber: Elastic.Elasticsearch.MlDataframeEvaluationRegressionMetricsHuber?
        public var rSquared: [String: JSON]?

        public init(
            mse: [String: JSON]? = nil,
            msle: Elastic.Elasticsearch.MlDataframeEvaluationRegressionMetricsMsle? = nil,
            huber: Elastic.Elasticsearch.MlDataframeEvaluationRegressionMetricsHuber? = nil,
            rSquared: [String: JSON]? = nil
        ) {
            self.mse = mse
            self.msle = msle
            self.huber = huber
            self.rSquared = rSquared
        }
    }
}
