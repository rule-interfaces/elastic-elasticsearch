public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationOutlierDetection: Hashable, Sendable, JSON.Coded {
        public var actualField: String
        public var predictedProbabilityField: String
        public var metrics: Elastic.Elasticsearch.MlDataframeEvaluationOutlierDetectionMetrics?

        public init(actualField: String, predictedProbabilityField: String, metrics: Elastic.Elasticsearch.MlDataframeEvaluationOutlierDetectionMetrics? = nil) {
            self.actualField = actualField
            self.predictedProbabilityField = predictedProbabilityField
            self.metrics = metrics
        }
    }
}
