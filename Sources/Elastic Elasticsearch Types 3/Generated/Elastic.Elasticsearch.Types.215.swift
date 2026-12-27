public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTextEmbeddingInferenceUpdateOptions: Hashable, Sendable, JSON.Coded {
        public var tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions?
        public var resultsField: String?

        public init(tokenization: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions? = nil, resultsField: String? = nil) {
            self.tokenization = tokenization
            self.resultsField = resultsField
        }
    }
}
