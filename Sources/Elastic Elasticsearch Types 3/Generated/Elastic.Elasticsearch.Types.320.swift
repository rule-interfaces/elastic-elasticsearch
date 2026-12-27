public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestInferenceConfig: Hashable, Sendable, JSON.Coded {
        public var regression: Elastic.Elasticsearch.IngestInferenceConfigRegression?
        public var classification: Elastic.Elasticsearch.IngestInferenceConfigClassification?

        public init(regression: Elastic.Elasticsearch.IngestInferenceConfigRegression? = nil, classification: Elastic.Elasticsearch.IngestInferenceConfigClassification? = nil) {
            self.regression = regression
            self.classification = classification
        }
    }
}
