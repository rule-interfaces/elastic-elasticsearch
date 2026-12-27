public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationClassification: Hashable, Sendable, JSON.Coded {
        public var actualField: String
        public var predictedField: String?
        public var topClassesField: String?
        public var metrics: Elastic.Elasticsearch.MlDataframeEvaluationClassificationMetrics?

        public init(actualField: String, predictedField: String? = nil, topClassesField: String? = nil, metrics: Elastic.Elasticsearch.MlDataframeEvaluationClassificationMetrics? = nil) {
            self.actualField = actualField
            self.predictedField = predictedField
            self.topClassesField = topClassesField
            self.metrics = metrics
        }
    }
}
