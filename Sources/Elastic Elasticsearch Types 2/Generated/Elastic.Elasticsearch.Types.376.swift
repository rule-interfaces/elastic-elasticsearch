public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationRegressionMetricsHuber: Hashable, Sendable, JSON.Coded {
        public var delta: Double?

        public init(delta: Double? = nil) {
            self.delta = delta
        }
    }
}
