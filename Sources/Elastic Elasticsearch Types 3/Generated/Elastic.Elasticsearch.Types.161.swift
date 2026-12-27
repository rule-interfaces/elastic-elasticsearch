import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslTextExpansionQuery: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var modelText: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var pruningConfig: Elastic.Elasticsearch.TokenPruningConfig?

        public init(modelId: String, modelText: String, boost: Double? = nil, name: String? = nil, pruningConfig: Elastic.Elasticsearch.TokenPruningConfig? = nil) {
            self.modelId = modelId
            self.modelText = modelText
            self.boost = boost
            self.name = name
            self.pruningConfig = pruningConfig
        }
    }
}
