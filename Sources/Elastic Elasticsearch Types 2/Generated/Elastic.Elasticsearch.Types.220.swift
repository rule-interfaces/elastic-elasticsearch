public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsInferenceConfigContainer: Hashable, Sendable, JSON.Coded {
        public var regression: Elastic.Elasticsearch.MlRegressionInferenceOptions?
        public var classification: Elastic.Elasticsearch.MlClassificationInferenceOptions?

        public init(regression: Elastic.Elasticsearch.MlRegressionInferenceOptions? = nil, classification: Elastic.Elasticsearch.MlClassificationInferenceOptions? = nil) {
            self.regression = regression
            self.classification = classification
        }
    }
}
