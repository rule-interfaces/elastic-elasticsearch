public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationContainer: Hashable, Sendable, JSON.Coded {
        public var classification: Elastic.Elasticsearch.MlDataframeEvaluationClassification?
        public var outlierDetection: Elastic.Elasticsearch.MlDataframeEvaluationOutlierDetection?
        public var regression: Elastic.Elasticsearch.MlDataframeEvaluationRegression?

        public init(
            classification: Elastic.Elasticsearch.MlDataframeEvaluationClassification? = nil,
            outlierDetection: Elastic.Elasticsearch.MlDataframeEvaluationOutlierDetection? = nil,
            regression: Elastic.Elasticsearch.MlDataframeEvaluationRegression? = nil
        ) {
            self.classification = classification
            self.outlierDetection = outlierDetection
            self.regression = regression
        }
    }
}
