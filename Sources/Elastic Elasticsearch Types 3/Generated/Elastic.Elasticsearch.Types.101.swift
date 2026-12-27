public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnalysisLimits: Hashable, Sendable, JSON.Coded {
        public var categorizationExamplesLimit: Int64?
        public var modelMemoryLimit: Elastic.Elasticsearch.ByteSize?

        public init(categorizationExamplesLimit: Int64? = nil, modelMemoryLimit: Elastic.Elasticsearch.ByteSize? = nil) {
            self.categorizationExamplesLimit = categorizationExamplesLimit
            self.modelMemoryLimit = modelMemoryLimit
        }
    }
}
