public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationRegressionMetricsMsle: Hashable, Sendable, JSON.Coded {
        public var offset: Double?

        public init(offset: Double? = nil) {
            self.offset = offset
        }
    }
}
